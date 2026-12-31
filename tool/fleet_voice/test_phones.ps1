# Two Android phones, one test speaker and one running the main Open VTS app.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Speaker,
    [Parameter(Mandatory)][string]$Receiver,
    [ValidatePattern('\A(?-i:noWake|location|distance|hours|usage|usage2|summary|summary2|both|trips|trips2|trips30|summary30|today|dayFirstKm|dayFirstTime|hoursToday|undatedKm|undatedHours|plainHours|engine|elapsed|engine30|courtesy|paused|unclear|(?:day|date|dateOnly)(?:2[3-9]|30))\z')]
    [string]$Question = 'plainHours',
    [ValidateRange(1,5)][int]$VehicleOption = 1,
    [switch]$ExpectDirectAnswer,
    [switch]$FollowUpHours,
    [ValidateRange(0,17)][int]$FollowUpDelaySeconds = 0,
    [switch]$LocalFixture,
    [switch]$UseReceiverVoice
)
$ErrorActionPreference = 'Stop'
$package = 'com.openvts.app'
$target = if ($LocalFixture) { 'other' } else { 'live' }
$description = if ($LocalFixture) { 'SIMULATED vehicle' } else { 'Live vehicle' }
$probe = 'com.openvts.acoustictest'
$apk = Join-Path $PSScriptRoot '..\..\build\fleet-speaker\acoustic.apk'

if ($Speaker -eq $Receiver) { throw 'Connect two different phones.' }
if ($Question -eq 'unclear' -and ($VehicleOption -ne 1 -or $ExpectDirectAnswer)) {
    throw 'Use the unclear-reference check with a single approved vehicle and no direct-answer assertion.'
}
foreach ($serial in $Speaker,$Receiver) {
    if ($serial -notmatch '^[\w.:-]+$' -or (adb -s $serial get-state) -ne 'device') {
        throw "ADB phone unavailable or unauthorized: $serial"
    }
    if ((adb -s $serial shell am get-current-user) -ne '0') {
        throw 'Use the primary Android profile for this check.'
    }
    if ((adb -s $serial shell dumpsys audio | Select-String 'mAudioModeOwner:') -match 'MODE_IN_CALL|MODE_IN_COMMUNICATION') {
        throw "Finish the call before testing on $serial."
    }
}
if (!(Test-Path -LiteralPath $apk)) { throw 'Build the speaker helper first.' }
if ($LocalFixture -and !(adb -s $Receiver reverse --list | Select-String 'tcp:4143\s+tcp:4143')) {
    throw 'Missing isolated fixture mapping.'
}
if ((adb -s $Speaker shell pm path $probe) -match 'package:') {
    throw 'The speaker already has a test helper. Leaving it untouched.'
}
if ($UseReceiverVoice -and ($PSVersionTable.PSVersion -lt [version]'7.4' -or
    (adb -s $Receiver shell pm path $probe) -match 'package:')) {
    throw 'Transferring fixed samples requires PowerShell 7.4+ and no previous helper on the receiver.'
}
$processId = adb -s $Receiver shell pidof $package
if ($processId -notmatch '^\d+$') { throw 'Start Open VTS on the receiver first.' }

function Get-FleetEvents {
    # Do not clear the phone's logs. Copy only phase, HTTP and playback markers.
    adb -s $Receiver logcat -d "--pid=$processId" -s flutter:I |
        Select-String '\[Fleet(Voice|Http|Playback|Options)\]' | ForEach-Object Line
}
function Send-FleetSample([string]$Name) {
    $mode = if ($UseReceiverVoice) { 'true' } else { 'false' }
    $status = adb -s $Speaker shell am broadcast --include-stopped-packages -n "$probe/.Probe" --ei delay 100 --es probe $Name --ez sample $mode
    if (($status -join ' ') -notmatch 'Broadcast completed: result=0, data="done"') {
        throw "Could not play $Name. Check media volume and the offline Hindi voice. $status"
    }
}
function Copy-FleetSample([string]$Name) {
    # Only the fixed synthetic prompts ever cross this pipe. No app data or
    # microphone samples are read from either Open VTS installation.
    $result = adb -s $Receiver shell am broadcast --include-stopped-packages -n "$probe/.Probe" --es probe $Name --ez synthesize true
    if (($result -join ' ') -notmatch 'Broadcast completed: result=0, data="done"') {
        throw "Offline synthesis failed for $Name. $result"
    }
    $file = "files/$Name.wav"
    $sample = Join-Path (Split-Path $apk) "$Name.wav"
    $transfer = "/data/local/tmp/fleet-voice-$([guid]::NewGuid().ToString('N')).wav"
    adb -s $Receiver exec-out run-as $probe cat $file > $sample
    if ($LASTEXITCODE) { throw "Could not read synthetic sample $Name" }
    try {
        adb -s $Speaker push $sample $transfer
        if ($LASTEXITCODE) { throw "Could not transfer synthetic sample $Name" }
        adb -s $Speaker shell "cat $transfer | run-as $probe dd of=$file 2>/dev/null"
        if ($LASTEXITCODE) { throw "Could not load speaker sample $Name" }
    } finally {
        adb -s $Speaker shell rm -f $transfer
    }
    $source = adb -s $Receiver shell run-as $probe sha256sum $file
    $targetFile = adb -s $Speaker shell run-as $probe sha256sum $file
    if ($source -notmatch '^[0-9a-f]{64}' -or $source -ne $targetFile) {
        throw "Failed to transfer $Name."
    }
}
function Wait-FleetEvent([string]$Pattern,[int]$Timeout=24) {
    $deadline = (Get-Date).AddSeconds($Timeout)
    do {
        $events = @(Get-FleetEvents)
        $index = [array]::LastIndexOf($events,$script:cursor)
        if ($script:cursor -and $index -lt 0) { throw 'Receiver trace was lost. Repeat the tap test.' }
        for ($i=$index+1; $i -lt $events.Count; $i++) {
            $script:cursor = $events[$i]
            $entry = $events[$i] -replace '^.*?(?=\[Fleet)',''
            Write-Host $entry
            if ($entry -match '^\[FleetOptions\] (\d+)$') { $script:options = [int]$Matches[1] }
            if ($entry -match $Pattern) { return }
            if ($entry -match '^\[FleetPlayback\] failed|^\[FleetVoice\] (interrupted|idle|waiting)|^\[FleetHttp\] \w+ \w+ [45]\d\d') {
                throw "Receiver stopped before $Pattern"
            }
        }
        Start-Sleep -Milliseconds 240
    } while ((Get-Date) -lt $deadline)
    throw "Did not see $Pattern. Check the mic level and the receiver's status."
}

$options = 0
function Assert-FleetIdle {
    if ((adb -s $Receiver shell appops get $package RECORD_AUDIO) -match '\(running\)') {
        throw 'Microphone is still active.'
    }
    if (adb -s $Receiver shell dumpsys activity services $package |
        Select-String 'ServiceRecord.*Fleet') {
        throw 'Unexpected Fleet service.'
    }
}
function Get-FleetIcon {
    $windows = adb -s $Receiver shell dumpsys window windows
    $icons = @($windows | Select-String 'Window #\d+ Window\{.* u0 Fleet Agent\}:?' -Context 0,27)
    if ($icons.Count -ne 1) { throw 'Enable the floating button on the unlocked receiver.' }
    $details = $icons[0].Context.PostContext -join ' '
    if ($details -notmatch 'ty=APPLICATION_OVERLAY' -or $details -notmatch 'mHasSurface=true' -or
        $details -notmatch 'frame=\[(\d+),(\d+)\]\[(\d+),(\d+)\]') {
        throw 'No visible Fleet Agent shortcut.'
    }
    return [pscustomobject]@{
        X = [int](([int]$Matches[1] + [int]$Matches[3]) / 2)
        Y = [int](([int]$Matches[2] + [int]$Matches[4]) / 2)
    }
}

Assert-FleetIdle
$null = Get-FleetIcon
$initial = @(Get-FleetEvents)
$cursor = $initial | Select-Object -Last 1
$discovery = $initial | Where-Object { $_ -match '\[FleetHttp\] \w+ GET ' } | Select-Object -Last 1
if (!$discovery -or $discovery -notmatch "\[FleetHttp\] $target GET 200") {
    throw "No recent $description availability check. Reopen Fleet Agent with tracing enabled."
}
Write-Host "$description test"
adb -s $Speaker shell input keyevent KEYCODE_WAKEUP
$receiverInstalled = $false
$number = @('one','two','three','four','five')[$VehicleOption-1]
$dayReply = switch ($Question) {
    'undatedKm' { 'yesterday' }
    'undatedHours' { 'dayReply' }
}
$spokenQuestion = if ($Question -eq 'paused') { 'noWake' } else { $Question }
adb -s $Speaker install --user 0 -t $apk
if ($LASTEXITCODE) { throw 'Speaker helper installation failed.' }
try {
    if ($UseReceiverVoice) {
        adb -s $Receiver install --user 0 -t $apk
        if ($LASTEXITCODE) { throw 'Temporary voice synthesis helper installation failed.' }
        $receiverInstalled = $true
        adb -s $Speaker shell run-as $probe mkdir -p files
        Copy-FleetSample plain
        if ($FollowUpHours) { Copy-FleetSample plainHours }
        if ($dayReply) { Copy-FleetSample $dayReply }
        Copy-FleetSample $spokenQuestion
        if (!$ExpectDirectAnswer) {
            Copy-FleetSample $number
            Copy-FleetSample confirm
        }
    }
    # The former trigger phrase must have no effect until the icon is tapped.
    Send-FleetSample plain
    Start-Sleep -Seconds 3
    Assert-FleetIdle
    if ((Get-FleetEvents | Select-Object -Last 1) -ne $cursor) {
        throw 'Unexpected activity before tapping the icon.'
    }
    $icon = Get-FleetIcon
    adb -s $Receiver shell input tap $icon.X $icon.Y
    Wait-FleetEvent '\[FleetVoice\] listening -' 30
    if ((adb -s $Receiver shell dumpsys window | Select-String 'mCurrentFocus=') -notmatch 'com\.openvts\.app/.*FleetPanelActivity') {
        throw 'Expected only the small conversation panel.'
    }
    Send-FleetSample $spokenQuestion
    if ($dayReply) {
        # The date is deliberately omitted. A local clarification must
        # request a day before a single report is sent to the server.
        Wait-FleetEvent '\[FleetVoice\] speaking clarify|\[FleetHttp\] \w+ POST '
        if ($cursor -match '\[FleetHttp\]' -or $options -ne 0) {
            throw 'Expected a local date question before any vehicle query.'
        }
        Wait-FleetEvent '\[FleetPlayback\] complete'
        Wait-FleetEvent '\[FleetVoice\] listening clarify'
        Start-Sleep -Milliseconds 600
        Send-FleetSample $dayReply
    }
    Wait-FleetEvent "\[FleetHttp\] $target POST 200"
    Wait-FleetEvent '\[FleetVoice\] speaking (answer|clarify)'
    if ($cursor -match 'speaking clarify') {
        if ($ExpectDirectAnswer) { throw 'Expected a direct answer. No selection was made.' }
        if ($Question -eq 'unclear' -and $options -ne 1) {
            throw 'The intended single-match confirmation was not presented.'
        }
        if ($options -lt $VehicleOption) {
            throw 'No such numbered vehicle. Answer the clarification manually.'
        }
        Wait-FleetEvent '\[FleetPlayback\] complete' 55
        Wait-FleetEvent '\[FleetVoice\] listening clarify'
        Start-Sleep -Milliseconds 600
        if ($options -eq 1) { Send-FleetSample confirm } else { Send-FleetSample $number }
        Wait-FleetEvent "\[FleetHttp\] $target POST 200"
        Wait-FleetEvent '\[FleetVoice\] speaking answer'
    } elseif ($Question -eq 'unclear') {
        throw 'No confirmation was requested. Check the actual recognized text.'
    }
    Wait-FleetEvent '\[FleetPlayback\] complete' 55
    Wait-FleetEvent '\[FleetVoice\] listening answer'
    if ($FollowUpHours) {
        if ($FollowUpDelaySeconds) {
            Start-Sleep -Seconds $FollowUpDelaySeconds
            $focus = adb -s $Receiver shell dumpsys window | Select-String 'mCurrentFocus='
            if ($focus -notmatch 'com\.openvts\.app/.*FleetPanelActivity') {
                throw 'The panel closed before the delayed follow-up.'
            }
            Write-Host "Still open after $FollowUpDelaySeconds seconds"
        } else {
            Start-Sleep -Milliseconds 700
        }
        # No second tap. This must be a full new answer.
        Send-FleetSample plainHours
        Wait-FleetEvent "\[FleetHttp\] $target POST 200"
        Wait-FleetEvent '\[FleetVoice\] speaking answer'
        Wait-FleetEvent '\[FleetPlayback\] complete' 55
        Wait-FleetEvent '\[FleetVoice\] listening answer'
    }
    # Use receiver-side event timestamps, not the polling interval on the PC.
    function Get-TraceTime([string]$line) {
        if ($line -notmatch '^\d\d-\d\d (\d\d:\d\d:\d\d\.\d\d\d)') { throw 'Unexpected logcat timestamp.' }
        return [TimeSpan]::Parse($Matches[1], [CultureInfo]::InvariantCulture)
    }
    $started = Get-TraceTime $cursor
    Wait-FleetEvent '\[FleetVoice\] idle answer' 36
    $elapsed = (Get-TraceTime $cursor) - $started
    if ($elapsed.TotalSeconds -lt 0) { $elapsed += [TimeSpan]::FromDays(1) }
    if ($elapsed.TotalSeconds -lt 19.9 -or $elapsed.TotalSeconds -gt 30) {
        throw "Unexpected follow-up duration $elapsed"
    }
    Write-Host "Final follow-up window lasted $($elapsed.TotalSeconds) seconds"
    Start-Sleep -Seconds 1
    Assert-FleetIdle
    $null = Get-FleetIcon
    Write-Host "$description question and spoken answer completed. Check the displayed vehicle and answer against the fleet view."
} finally {
    if ($receiverInstalled) {
        adb -s $Receiver shell pm uninstall --user 0 $probe
        if ($LASTEXITCODE) { Write-Warning 'Temporary synthesis helper removal failed.' }
    }
    adb -s $Speaker shell pm uninstall --user 0 $probe
    if ($LASTEXITCODE) { Write-Warning 'Temporary speaker helper removal failed.' }
}
