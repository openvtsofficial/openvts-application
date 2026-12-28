import 'package:flutter/material.dart';

import '../helpers/widget_localizations.dart';

class OpenVtsSearchField extends StatefulWidget {
  const OpenVtsSearchField({
    required this.hintText,
    required this.onChanged,
    this.onSubmitted,
    this.controller,
    this.value,
    this.maxLength,
    this.autofocus = false,
    super.key,
  });

  final String hintText;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final String? value;
  final int? maxLength;
  final bool autofocus;

  @override
  State<OpenVtsSearchField> createState() => _OpenVtsSearchFieldState();
}

class _OpenVtsSearchFieldState extends State<OpenVtsSearchField> {
  late final _local = TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(OpenVtsSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final text = widget.value;
    if (widget.controller == null &&
        text != null &&
        oldWidget.value != text &&
        _local.text.trim() != text.trim()) {
      _local.value = TextEditingValue(
          text: text, selection: TextSelection.collapsed(offset: text.length));
    }
  }

  @override
  void dispose() {
    _local.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final input = widget.controller ?? _local;
    return ValueListenableBuilder<TextEditingValue>(
        valueListenable: input,
        builder: (context, value, _) => TextField(
              controller: input,
              autofocus: widget.autofocus,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              textInputAction: TextInputAction.search,
              autocorrect: false,
              maxLength: widget.maxLength,
              decoration: InputDecoration(
                counterText: '',
                hintText: widget.hintText,
                hintMaxLines: 1,
                fillColor: scheme.surfaceContainer,
                prefixIcon: const Icon(Icons.search_rounded, size: 22),
                suffixIcon: value.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: context.widgetL10n.clearSearch,
                        icon: const Icon(Icons.cancel_rounded, size: 19),
                        onPressed: () {
                          input.clear();
                          widget.onChanged('');
                        },
                      ),
              ),
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
            ));
  }
}
