import 'package:flutter/material.dart';

/// В БД иконка хранится строковым ключом, а в приложении используется
/// константа Icons.* (так иконки корректно работают в release-сборке).
const Map<String, IconData> antivirusIcons = {
  'security': Icons.security,
  'bug_report': Icons.bug_report,
  'cleaning_services': Icons.cleaning_services,
  'computer': Icons.computer,
  'filter_drama': Icons.filter_drama,
};

IconData iconFromKey(String key) => antivirusIcons[key] ?? Icons.security;

String keyFromIcon(IconData icon) {
  for (final entry in antivirusIcons.entries) {
    if (entry.value == icon) return entry.key;
  }
  return 'security';
}
