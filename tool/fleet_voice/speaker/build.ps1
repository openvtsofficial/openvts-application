# Requires JDK 17 on PATH, Android platform 35 and build-tools 35.0.0.
param([string]$Sdk = $env:ANDROID_HOME)
$ErrorActionPreference = 'Stop'
$root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..'))
if (!$Sdk) { $Sdk = $env:ANDROID_SDK_ROOT }
if (!$Sdk) {
    $line = Get-Content -LiteralPath "$root\android\local.properties" | Where-Object { $_ -match '^sdk\.dir=' }
    if (!$line) { throw 'Pass -Sdk with the path to your Android SDK.' }
    $Sdk = $line.Substring(8).Replace('\\', '\').Replace('\:', ':')
}
$tools = Join-Path $Sdk 'build-tools\35.0.0'
$platform = Join-Path $Sdk 'platforms\android-35\android.jar'
$out = Join-Path $root 'build\fleet-speaker'
New-Item -ItemType Directory -Force -Path "$out\classes", "$out\dex" | Out-Null

function Invoke-SpeakerTool {
    param($Executable)
    & $Executable @args
    if ($LASTEXITCODE -ne 0) { throw "$Executable failed ($LASTEXITCODE)" }
}

Invoke-SpeakerTool javac.exe -encoding UTF-8 --release 8 -cp $platform -d "$out\classes" "$PSScriptRoot\Probe.java"
Invoke-SpeakerTool jar.exe cf "$out\probe.jar" -C "$out\classes" .
Invoke-SpeakerTool java.exe -cp "$tools\lib\d8.jar" com.android.tools.r8.D8 --lib $platform --min-api 26 --output "$out\dex" "$out\probe.jar"
Invoke-SpeakerTool "$tools\aapt2.exe" link -I $platform --manifest "$PSScriptRoot\AndroidManifest.xml" -o "$out\unsigned.apk"
Invoke-SpeakerTool jar.exe uf "$out\unsigned.apk" -C "$out\dex" classes.dex
Invoke-SpeakerTool "$tools\zipalign.exe" -f 4 "$out\unsigned.apk" "$out\aligned.apk"

# The disposable helper uses a local test key, independent of any application signing keys.
$key = "$out\test.keystore"
if (!(Test-Path -LiteralPath $key)) {
    Invoke-SpeakerTool keytool.exe -genkeypair -keystore $key -alias test -storepass android -keypass android -keyalg RSA -validity 3650 -dname 'CN=Fleet Speaker Test'
}
Invoke-SpeakerTool java.exe -jar "$tools\lib\apksigner.jar" sign --ks $key --ks-pass pass:android --out "$out\acoustic.apk" "$out\aligned.apk"
Invoke-SpeakerTool java.exe -jar "$tools\lib\apksigner.jar" verify "$out\acoustic.apk"
Write-Output "$out\acoustic.apk"
