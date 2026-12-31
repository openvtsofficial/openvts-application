import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/widgets/open_vts_page_scaffold.dart';
import 'conversation_window.dart';
import 'fleet_agent_controller.dart';
import 'fleet_control_review.dart';
import 'fleet_conversation.dart';
import 'fleet_voice.dart';

class FleetAgentScreen extends ConsumerStatefulWidget {
  const FleetAgentScreen({super.key});

  @override
  ConsumerState<FleetAgentScreen> createState() => _FleetAgentScreenState();
}

class _FleetAgentScreenState extends ConsumerState<FleetAgentScreen> {
  final _input = TextEditingController();
  FleetAgentController? _current;

  @override
  void dispose() {
    _current?.leaveScreen();
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final agent = ref.watch(fleetAgentControllerProvider);
    _current = agent;
    if (ModalRoute.isCurrentOf(context) == false) agent.leaveScreen();
    final reply = agent.reply;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final hindi = agent.language == 'hi' ||
        (agent.language.isEmpty &&
            Localizations.localeOf(context).languageCode == 'hi');
    final hasChoices = reply != null && reply.choices.isNotEmpty;
    final confirmation = confirmationQuestion(reply);
    final selectable = agent.ready ||
        agent.phase == AgentPhase.listening ||
        agent.phase == AgentPhase.speaking;
    void submit() {
      if (!agent.ready || _input.text.trim().isEmpty) return;
      final question = _input.text;
      _input.clear();
      FocusScope.of(context).unfocus();
      agent.ask(question);
    }

    return OpenVtsPageScaffold(
      title: 'Fleet Agent',
      padding: EdgeInsets.zero,
      actions: [
        if (FleetVoice.supported)
          IconButton(
            tooltip: agent.readAloud
                ? (hindi ? 'आवाज़ बंद करें' : 'Mute answers')
                : (hindi ? 'जवाब सुनाएँ' : 'Read answers aloud'),
            icon: Icon(agent.readAloud
                ? Icons.volume_up_outlined
                : Icons.volume_off_outlined),
            onPressed: agent.ready ? agent.toggleSpeaker : null,
          ),
        IconButton(
          tooltip: hindi ? 'नया सवाल' : 'New question',
          icon: const Icon(Icons.add_comment_outlined),
          onPressed: agent.ready
              ? () {
                  agent.clear();
                  _input.clear();
                }
              : null,
        ),
      ],
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(children: [
            Expanded(
                child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                if (FleetVoice.supported)
                  _VoicePanel(agent: agent, hindi: hindi),
                if (agent.question.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: const BorderRadiusDirectional.only(
                              topStart: Radius.circular(16),
                              topEnd: Radius.circular(16),
                              bottomStart: Radius.circular(16),
                              bottomEnd: Radius.circular(4),
                            )),
                        child: Text(agent.question,
                            style: text.bodyLarge
                                ?.copyWith(color: colors.onPrimary)),
                      )),
                ],
                if (agent.phase == AgentPhase.asking ||
                    agent.phase == AgentPhase.checking)
                  const Padding(
                      padding: EdgeInsets.symmetric(vertical: 18),
                      child: LinearProgressIndicator()),
                if (reply != null) ...[
                  const SizedBox(height: 6),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(children: [
                            const Icon(Icons.graphic_eq_rounded, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Text('Fleet Agent',
                                    style: text.labelLarge)),
                          ]),
                          const SizedBox(height: 8),
                          SelectableText(confirmation ?? reply.message,
                              style: text.bodyLarge?.copyWith(height: 1.5)),
                          if (agent.control case final action?) ...[
                            const SizedBox(height: 12),
                            FleetControlReview(
                                key: ObjectKey(reply),
                                action: action,
                                hindi: reply.language.startsWith('hi'),
                                enabled: agent.ready),
                          ],
                          if (confirmation != null) ...[
                            const SizedBox(height: 12),
                            Wrap(spacing: 12, runSpacing: 8, children: [
                              FilledButton(
                                onPressed: selectable
                                    ? () => agent.ask('', choice: 0)
                                    : null,
                                child: Text(hindi ? 'हाँ' : 'Yes'),
                              ),
                              OutlinedButton(
                                onPressed: selectable
                                    ? agent.declineConfirmation
                                    : null,
                                child: Text(hindi ? 'नहीं' : 'No'),
                              ),
                            ]),
                          ] else if (hasChoices) ...[
                            const SizedBox(height: 14),
                            Text(
                                agent.voiceOn
                                    ? (hindi
                                        ? 'नंबर बोलें या विकल्प चुनें'
                                        : 'Say the number or tap an option')
                                    : (hindi
                                        ? 'विकल्प चुनें'
                                        : 'Choose an option'),
                                style: text.labelLarge),
                            for (final (index, option) in reply.choices.indexed)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: OutlinedButton(
                                  onPressed: selectable
                                      ? () => agent.ask('', choice: index)
                                      : null,
                                  child: Row(children: [
                                    Text('${index + 1}'),
                                    const SizedBox(width: 12),
                                    Expanded(child: Text(option.label)),
                                    const Icon(Icons.chevron_right_rounded,
                                        size: 18),
                                  ]),
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
                if (agent.notice != null)
                  Semantics(
                      liveRegion: true,
                      child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(agent.notice!,
                              style: text.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600)))),
                if (FleetVoice.supported)
                  _FloatingButtonSetting(
                      key: ObjectKey(agent), agent: agent, hindi: hindi),
                if (agent.question.isEmpty &&
                    agent.notice == null &&
                    agent.ready) ...[
                  const SizedBox(height: 14),
                  Text(hindi ? 'पूछकर देखें' : 'Try asking',
                      style: text.titleMedium),
                  const SizedBox(height: 6),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(children: [
                      for (final (icon, example) in [
                        (
                          Icons.location_on_outlined,
                          hindi ? 'मेरी गाड़ी कहाँ है?' : 'Where is my vehicle?'
                        ),
                        (
                          Icons.route_outlined,
                          hindi
                              ? 'मेरी गाड़ी कल कितने किलोमीटर चली थी?'
                              : 'How far did my vehicle travel yesterday?'
                        ),
                      ])
                        ListTile(
                          minLeadingWidth: 24,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          leading: Icon(icon),
                          title: Text(example, style: text.bodyMedium),
                          trailing: Icon(Icons.south_east_rounded,
                              size: 18, color: colors.onSurfaceVariant),
                          onTap: () => _input.value = TextEditingValue(
                              text: example,
                              selection: TextSelection.collapsed(
                                  offset: example.length)),
                        ),
                    ]),
                  ),
                ],
              ],
            )),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: TextField(
                controller: _input,
                minLines: 1,
                maxLines: 3,
                maxLength: 1000,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => submit(),
                decoration: InputDecoration(
                  hintText: reply?.contextToken != null
                      ? (hindi ? 'अपना जवाब लिखें' : 'Your reply')
                      : (hindi ? 'सवाल लिखें' : 'Ask about a vehicle'),
                  counterText: '',
                  hintMaxLines: 2,
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _input,
                    builder: (_, value, __) => Padding(
                      padding: const EdgeInsetsDirectional.only(end: 4),
                      child: IconButton.filled(
                        tooltip: hindi ? 'भेजें' : 'Send',
                        onPressed: agent.ready && value.text.trim().isNotEmpty
                            ? submit
                            : null,
                        icon: const Icon(Icons.arrow_upward_rounded, size: 20),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _VoicePanel extends StatelessWidget {
  const _VoicePanel({required this.agent, required this.hindi});
  final FleetAgentController agent;
  final bool hindi;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final seconds = ConversationWindow.duration.inSeconds;
    final tapToAsk =
        hindi ? 'बात करने के लिए माइक दबाएँ' : 'Tap the mic to talk';
    final status = switch (agent.phase) {
      AgentPhase.idle => tapToAsk,
      AgentPhase.checking =>
        hindi ? 'Fleet Agent की जाँच हो रही है…' : 'Checking Fleet Agent…',
      AgentPhase.preparing =>
        hindi ? 'आवाज़ पहचानने की तैयारी…' : 'Preparing offline voice…',
      AgentPhase.listening when agent.inConversation =>
        hindi ? 'अगला सवाल सीधे पूछें' : 'Ask your next question',
      AgentPhase.listening => hindi ? 'सुन रहा हूँ…' : 'Listening…',
      AgentPhase.transcribing =>
        hindi ? 'आवाज़ पहचान रहा हूँ…' : 'Transcribing on device…',
      AgentPhase.asking => hindi ? 'जवाब खोज रहा हूँ…' : 'Checking your fleet…',
      AgentPhase.speaking => hindi ? 'जवाब सुना रहा हूँ…' : 'Reading aloud…',
    };
    final stop = !agent.ready;
    final canChange = !agent.voiceOn && agent.ready;
    final listening = agent.phase == AgentPhase.listening;
    const languages = {
      'hi': 'हिन्दी',
      'en': 'English',
      '': 'Auto',
      'mr': 'मराठी',
      'bn': 'বাংলা',
      'ur': 'اردو',
      'ar': 'العربية',
      'es': 'Español',
      'fr': 'Français',
      'pt': 'Português',
      'de': 'Deutsch',
      'zh': '中文',
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 18),
        child: Column(children: [
          Row(children: [
            Expanded(
                child: PopupMenuButton<String>(
              tooltip: hindi ? 'बोलने की भाषा' : 'Speech language',
              initialValue: agent.language,
              enabled: canChange,
              onSelected: agent.setLanguage,
              itemBuilder: (_) => [
                for (final language in languages.entries)
                  CheckedPopupMenuItem(
                    value: language.key,
                    checked: language.key == agent.language,
                    child: Text(language.key.isEmpty
                        ? (hindi
                            ? 'भाषा अपने आप पहचानें'
                            : 'Detect language automatically')
                        : language.value),
                  ),
              ],
              child: SizedBox(
                  height: 48,
                  child: Row(children: [
                    const Icon(Icons.translate_rounded, size: 19),
                    const SizedBox(width: 8),
                    Flexible(
                        child: Text(languages[agent.language] ?? 'Auto',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge)),
                    if (canChange)
                      const Icon(Icons.expand_more_rounded, size: 18),
                  ])),
            )),
          ]),
          const SizedBox(height: 6),
          _MicMeter(
            level: agent.micLevel,
            listening: listening,
            hindi: hindi,
            button: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: IconButton.filled(
                tooltip: stop ? (hindi ? 'रोकें' : 'Stop') : tapToAsk,
                style: IconButton.styleFrom(fixedSize: const Size.square(68)),
                icon: Icon(stop ? Icons.stop_rounded : Icons.mic_rounded,
                    size: 34),
                onPressed: stop ? agent.stop : agent.start,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
              liveRegion: true,
              child: Text(status,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium)),
          if (agent.inConversation) ...[
            const SizedBox(height: 4),
            Text(
              hindi
                  ? '$seconds सेकंड की चुप्पी के बाद माइक बंद हो जाएगा।'
                  : 'The mic turns off after $seconds seconds of silence.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
          if (listening) ...[
            // A quiet room still has small positive input. Only sustained
            // digital silence or missing frames warrant a warning.
            ValueListenableBuilder<double>(
              valueListenable: agent.micLevel,
              builder: (_, level, __) => level <= 0
                  ? _SilentMicWarning(hindi: hindi)
                  : const SizedBox.shrink(),
            ),
          ],
          if (agent.phase == AgentPhase.preparing)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: LinearProgressIndicator(
                  value: agent.progress >= 1 ? null : agent.progress),
            ),
        ]),
      ),
    );
  }
}

class _FloatingButtonSetting extends StatefulWidget {
  const _FloatingButtonSetting({
    super.key,
    required this.agent,
    required this.hindi,
  });

  final FleetAgentController agent;
  final bool hindi;

  @override
  State<_FloatingButtonSetting> createState() => _FloatingButtonSettingState();
}

class _FloatingButtonSettingState extends State<_FloatingButtonSetting>
    with WidgetsBindingObserver {
  bool _checking = false;
  bool _requested = false;
  bool _needsPermission = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Spend a settings request once. An unrelated later resume must never
    // make the icon appear after a denial, account change or navigation.
    if (_requested) {
      _requested = false;
      if (ModalRoute.of(context)?.isCurrent != true) {
        setState(() => _checking = false);
        return;
      }
      unawaited(_toggle(true, returning: true));
    } else if (widget.agent.floatingEnabled && !_checking) {
      unawaited(_checkRevocation());
    }
  }

  Future<void> _checkRevocation() async {
    final allowed = await FleetVoice.panelAllowed();
    if (!mounted || allowed || _checking || !widget.agent.floatingEnabled) {
      return;
    }
    await widget.agent.setFloating(false);
  }

  Future<void> _toggle(bool enabled, {bool returning = false}) async {
    setState(() {
      _checking = true;
      _needsPermission = false;
    });
    try {
      if (enabled && !await FleetVoice.panelAllowed()) {
        if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
        if (!returning) {
          _requested = true;
          final opened = await FleetVoice.openPanelSettings();
          if (!mounted || opened || !_requested) return;
          _requested = false;
        }
        _needsPermission = true;
        return;
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      final ok = await widget.agent.setFloating(enabled);
      if (!mounted || ok) return;
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
        content: Text(widget.hindi
            ? 'फ़्लोटिंग बटन बदल नहीं पाया। फिर कोशिश करें।'
            : 'Could not update the floating button. Try again.'),
      ));
    } finally {
      if (mounted && !_requested) setState(() => _checking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final agent = widget.agent;
    final hi = widget.hindi;
    final seconds = ConversationWindow.duration.inSeconds;
    final busy = _checking || agent.floatingBusy;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SwitchListTile.adaptive(
          contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 12),
          secondary: CircleAvatar(
            radius: 17,
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            child: const Icon(Icons.graphic_eq_rounded, size: 21),
          ),
          title: Text(hi ? 'फ़्लोटिंग बटन' : 'Floating button',
              style: theme.textTheme.titleMedium),
          value: agent.floatingEnabled,
          onChanged:
              busy || (!agent.floatingEnabled && !agent.ready) ? null : _toggle,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: Text(
            hi
                ? 'दूसरे ऐप पर दिखने वाला बटन दबाने पर ही माइक खुलेगा। हर जवाब के बाद $seconds सेकंड तक अगला सवाल पूछ सकते हैं। Android ने Open VTS बंद किया तो बटन हट जाएगा।'
                : 'Tap the button over other apps to start the mic. Ask follow-ups for $seconds seconds after each answer. The button disappears if Android closes Open VTS.',
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        if (_needsPermission)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Semantics(
              liveRegion: true,
              child: Text(
                  hi
                      ? 'बटन दिखाने के लिए Android सेटिंग में Open VTS को “दूसरे ऐप्स के ऊपर दिखाएँ” की अनुमति दें।'
                      : 'To show the button, allow Open VTS to display over other apps in Android settings.',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.error)),
            ),
          ),
      ]),
    );
  }
}

class _MicMeter extends StatelessWidget {
  const _MicMeter({
    required this.level,
    required this.listening,
    required this.hindi,
    required this.button,
  });

  final ValueListenable<double> level;
  final bool listening;
  final bool hindi;
  final Widget button;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // Both sides fill from the mic outwards as the live signal increases.
    const heights = [12.0, 26.0, 42.0, 22.0, 32.0, 14.0, 24.0, 12.0, 6.0];
    return ValueListenableBuilder<double>(
      valueListenable: level,
      child: button,
      builder: (context, value, child) {
        final amount = listening ? value.clamp(0.0, 1.0) : 0;
        Widget bars(TextDirection direction) => Row(
              textDirection: direction,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final (i, height) in heights.indexed)
                  Container(
                    width: 4,
                    height: height,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: i < amount * heights.length
                          ? colors.primary
                          : colors.outlineVariant,
                    ),
                  ),
              ],
            );
        return Row(textDirection: TextDirection.ltr, children: [
          Expanded(
              child: listening
                  ? Semantics(
                      container: true,
                      label: hindi ? 'माइक का स्तर' : 'Mic level',
                      value: '${(amount * 100).round()}%',
                      child: bars(TextDirection.rtl),
                    )
                  : bars(TextDirection.rtl)),
          child!,
          Expanded(child: bars(TextDirection.ltr)),
        ]);
      },
    );
  }
}

class _SilentMicWarning extends StatefulWidget {
  const _SilentMicWarning({required this.hindi});

  final bool hindi;

  @override
  State<_SilentMicWarning> createState() => _SilentMicWarningState();
}

class _SilentMicWarningState extends State<_SilentMicWarning> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_timer.isActive) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          widget.hindi
              ? 'माइक से आवाज़ नहीं मिल रही। फ़ोन का माइक चालू करें और दूसरे ऐप में रिकॉर्डिंग रोकें।'
              : 'No mic signal. Check microphone access and stop recording in other apps.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
