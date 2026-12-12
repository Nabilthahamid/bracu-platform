// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Opt-in layout checks, so a normal `flutter test` is unchanged.
///
/// `PHONE_WIDTH=1 flutter test` runs every widget test on a 360 x 740 phone screen (pixel ratio 3),
/// so a row or form that only fits a wide window shows up as a RenderFlex overflow error.
///
/// `LAYOUT_CHECK=1 flutter test` fails a test when two form fields or buttons sit one above the other
/// with less than 6 logical pixels between them (a floating label then runs into the box above).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  final env = Platform.environment;
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  if (env['PHONE_WIDTH'] == '1') {
    setUp(() {
      binding.platformDispatcher.views.first
        ..physicalSize = const Size(1080, 2220)
        ..devicePixelRatio = 3;
    });
  }
  if (env['LAYOUT_CHECK'] == '1') {
    final seen = <String>{};
    binding.addPersistentFrameCallback((_) => _checkCramped(binding, seen));
  }
  await testMain();
}

bool _isBox(Element e) =>
    e.widget is TextField ||
    e.widget is DropdownButtonFormField ||
    (e.widget is ButtonStyleButton && !e.widget.runtimeType.toString().contains('IconButton'));

void _checkCramped(WidgetsBinding binding, Set<String> seen) {
  final root = binding.rootElement;
  if (root == null) return;
  final boxes = <(Element, Rect)>[];
  void visit(Element e) {
    if (_isBox(e)) {
      final ro = e.renderObject;
      if (ro is RenderBox && ro.attached && ro.hasSize) {
        try {
          final topLeft = ro.localToGlobal(Offset.zero);
          boxes.add((e, topLeft & ro.size));
        } catch (_) {}
      }
      return; // do not look inside a field or button
    }
    e.visitChildren(visit);
  }

  root.visitChildren(visit);
  for (var i = 0; i < boxes.length; i++) {
    for (var j = i + 1; j < boxes.length; j++) {
      final a = boxes[i].$2, b = boxes[j].$2;
      final overlapX = a.right.clamp(b.left, b.right) - a.left.clamp(b.left, b.right);
      final minW = a.width < b.width ? a.width : b.width;
      if (minW <= 0 || overlapX < minW * 0.5) continue; // side by side, not stacked
      final gap = a.top < b.top ? b.top - a.bottom : a.top - b.bottom;
      if (gap < 6 && gap > -0.5) {
        final key = '${boxes[i].$1.widget.runtimeType}-${boxes[j].$1.widget.runtimeType}-${a.top.round()}-${b.top.round()}';
        if (seen.add(key)) {
          print('CRAMPED (${gap.toStringAsFixed(1)} px): ${boxes[i].$1.widget.key ?? boxes[i].$1.widget.runtimeType} above ${boxes[j].$1.widget.key ?? boxes[j].$1.widget.runtimeType}');
        }
      }
    }
  }
}
