/// Keep localization PATCH requests limited to fields changed by the user.
Map<String, dynamic> changedLocalizationFields(
  Map<String, dynamic> next,
  Map<String, dynamic>? previous,
) {
  if (previous == null) return next;
  return {
    for (final entry in next.entries)
      if (previous[entry.key] != entry.value) entry.key: entry.value,
  };
}
