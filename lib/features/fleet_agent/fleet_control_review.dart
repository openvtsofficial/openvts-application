import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fleet_agent_api.dart';
import 'fleet_conversation.dart';
import 'fleet_voice.dart';

/// A spoken intent can only offer this button. The two network operations
/// require separate touches on an unlocked phone in the foreground.
class FleetControlReview extends ConsumerStatefulWidget {
  const FleetControlReview(
      {super.key,
      required this.action,
      required this.hindi,
      required this.enabled});
  final FleetControl action;
  final bool hindi;
  final bool enabled;

  @override
  ConsumerState<FleetControlReview> createState() => _FleetControlReviewState();
}

class _FleetControlReviewState extends ConsumerState<FleetControlReview>
    with WidgetsBindingObserver {
  bool _busy = false;
  bool _reviewing = false;
  bool _consumed = false;
  int _epoch = 0;
  BuildContext? _dialog;
  String? _message;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _epoch++;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _epoch++;
      final dialog = _dialog;
      if (dialog != null &&
          dialog.mounted &&
          ModalRoute.of(dialog)?.isCurrent == true) {
        Navigator.of(dialog).pop(false);
      }
    }
  }

  String say(String en, String hi) => widget.hindi ? hi : en;
  String get title => widget.action == FleetControl.immobilize
      ? say('Immobilize vehicle', 'गाड़ी का फ़्यूल लॉक लगाएँ')
      : say('Restore fuel supply', 'फ़्यूल लॉक खोलें');
  bool current(int epoch) =>
      mounted &&
      _epoch == epoch &&
      widget.enabled &&
      ModalRoute.of(context)?.isCurrent == true &&
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;

  Future<void> review() async {
    if (_busy || _consumed || !widget.enabled) return;
    final epoch = ++_epoch;
    final api = ref.read(fleetAgentApiProvider);
    final action = widget.action.name;
    final unknown = say(
        'Delivery unconfirmed. Check command history before trying again.',
        'कमांड की पुष्टि नहीं हुई। दोबारा कोशिश से पहले कमांड हिस्ट्री देखें।');
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      if (!await FleetVoice.canReview() || !current(epoch)) return;
      final result = await api.reviewControl(action);
      if (!current(epoch)) return;
      if (result['ready'] != true) {
        _message = switch (result['reason']) {
          'selection' => say('Select the vehicle in Map → Commands.',
              'मैप में गाड़ी चुनें और कमांड खोलें।'),
          'parked' => say(
              'Fresh GPS, zero speed and ignition off are required.',
              'ताज़ा GPS, शून्य गति और इग्निशन बंद होने की पुष्टि ज़रूरी है।'),
          'mapping' => say(
              'This tracker has no verified control for this action.',
              'इस ट्रैकर में इस काम के लिए सत्यापित कमांड नहीं है।'),
          _ => say('Vehicle control unavailable.',
              'अभी गाड़ी का नियंत्रण उपलब्ध नहीं है।'),
        };
        return;
      }
      final token = result['token'];
      final label = result['label'];
      if (result['action'] != action ||
          token is! String ||
          !RegExp(r'^[a-f0-9]{48}$').hasMatch(token) ||
          label is! String ||
          label.trim().isEmpty ||
          label.length > 160 ||
          RegExp(r'[\p{Cc}\p{Cf}]', unicode: true).hasMatch(label)) {
        throw const FormatException();
      }
      final timer = Stopwatch()..start();
      if (!mounted) return;
      setState(() => _reviewing = true);
      final approved = await showDialog<bool>(
        context: context,
        useRootNavigator: false,
        builder: (dialog) {
          _dialog = dialog;
          return AlertDialog(
            title: Text(title),
            content: Text(
                '$label\n\n${say("Confirm only if this vehicle is safely parked and the ignition is off. Approval expires in 20 seconds.", "गाड़ी सुरक्षित खड़ी है और इग्निशन बंद है, इसकी पुष्टि करके ही भेजें। मंज़ूरी 20 सेकंड में समाप्त हो जाएगी।")}'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(dialog, false),
                  child: Text(say('Cancel', 'रद्द करें'))),
              FilledButton(
                  onPressed: () => Navigator.pop(dialog, true),
                  child: Text(say('Confirm and send', 'पुष्टि करके भेजें'))),
            ],
          );
        },
      );
      _dialog = null;
      if (mounted) setState(() => _reviewing = false);
      if (approved != true || !current(epoch)) return;
      if (timer.elapsed >= const Duration(seconds: 20)) {
        _message =
            say('Expired. Review again.', 'समय समाप्त हुआ। फिर से जाँचें।');
        return;
      }
      if (!await FleetVoice.canReview() ||
          !current(epoch) ||
          !identical(api, ref.read(fleetAgentApiProvider))) {
        return;
      }
      _consumed = true;
      final response = await api.confirmControl(action, token);
      _message = response['submitted'] == true
          ? say(
              'Sent to the tracker. Check command history for acknowledgment.',
              'कमांड भेजी गई है। ट्रैकर की पुष्टि कमांड हिस्ट्री में देखें।')
          : unknown;
    } catch (_) {
      _message = _consumed
          ? unknown
          : say('Could not verify access or vehicle status. No command sent.',
              'अनुमति या गाड़ी की स्थिति की जाँच नहीं हो सकी। कमांड नहीं भेजी गई।');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (!_consumed)
          OutlinedButton.icon(
              onPressed: widget.enabled && !_busy ? review : null,
              icon: const Icon(Icons.verified_user_outlined),
              label: Text(say('Review · $title', 'जाँचें · $title'))),
        if (_busy && !_reviewing) const LinearProgressIndicator(),
        if (_message != null)
          Semantics(liveRegion: true, child: Text(_message!)),
      ]);
}
