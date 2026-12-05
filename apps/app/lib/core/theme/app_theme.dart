import 'package:material_ui/material_ui.dart';

ThemeData buildTheme() => ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F4E79)),
  useMaterial3: true,
  // Used for any character the main font lacks, so Bangla always shows.
  fontFamilyFallback: const ['NotoSansBengali'],
);
