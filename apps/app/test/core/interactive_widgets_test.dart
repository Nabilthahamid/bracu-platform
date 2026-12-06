import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bracu_platform/core/widgets/interactive_widgets.dart';

Widget _wrap(Widget child, {bool reduceMotion = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Scaffold(body: child),
  ),
);

void main() {
  testWidgets('SkeletonList shows the requested number of cards', (t) async {
    await t.pumpWidget(_wrap(const SkeletonList(count: 3)));
    expect(find.byKey(const Key('skeletonList')), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(3));
  });

  testWidgets('EmptyState shows its text and runs the action', (t) async {
    var taps = 0;
    await t.pumpWidget(
      _wrap(
        EmptyState(
          icon: Icons.inbox,
          title: 'Nothing here',
          message: 'Try later',
          actionLabel: 'Refresh',
          onAction: () => taps++,
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text('Try later'), findsOneWidget);
    await t.tap(find.byKey(const Key('emptyAction')));
    expect(taps, 1);
  });

  testWidgets('EmptyState without an action has no button', (t) async {
    await t.pumpWidget(
      _wrap(const EmptyState(icon: Icons.inbox, title: 'Nothing here')),
    );
    await t.pumpAndSettle();
    expect(find.byKey(const Key('emptyAction')), findsNothing);
  });

  testWidgets('Pressable shrinks while pressed and keeps the child tap', (
    t,
  ) async {
    var taps = 0;
    await t.pumpWidget(
      _wrap(
        Pressable(
          child: ElevatedButton(
            onPressed: () => taps++,
            child: const Text('Go'),
          ),
        ),
      ),
    );
    final g = await t.startGesture(t.getCenter(find.text('Go')));
    await t.pump(const Duration(milliseconds: 200));
    expect(t.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 0.97);
    await g.up();
    await t.pump(const Duration(milliseconds: 200));
    expect(t.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
    expect(taps, 1);
  });

  testWidgets('Pressable does nothing extra when motion is reduced', (t) async {
    await t.pumpWidget(
      _wrap(const Pressable(child: Text('Go')), reduceMotion: true),
    );
    expect(find.byType(AnimatedScale), findsNothing);
  });

  testWidgets(
    'StaggerIn animates early items only, and never with reduced motion',
    (t) async {
      await t.pumpWidget(_wrap(const StaggerIn(index: 0, child: Text('a'))));
      expect(find.byType(FadeTransition), findsWidgets);
      await t.pumpAndSettle();
      await t.pumpWidget(_wrap(const StaggerIn(index: 20, child: Text('b'))));
      expect(find.text('b'), findsOneWidget);
      await t.pumpWidget(
        _wrap(const StaggerIn(index: 0, child: Text('c')), reduceMotion: true),
      );
      expect(find.text('c'), findsOneWidget);
    },
  );

  testWidgets('showFeedback shows a message and an Undo that works', (t) async {
    var undone = false;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showFeedback(
                context,
                'Saved',
                undoLabel: 'Undo',
                onUndo: () => undone = true,
              ),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );
    await t.tap(find.text('go'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Saved'), findsOneWidget);
    await t.tap(find.text('Undo'));
    expect(undone, isTrue);
  });

  testWidgets('BusyButton disables itself and shows a spinner while busy', (
    t,
  ) async {
    var taps = 0;
    await t.pumpWidget(
      _wrap(BusyButton(label: 'Save', busy: true, onPressed: () => taps++)),
    );
    await t.pump(const Duration(milliseconds: 300));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await t.tap(find.byType(FilledButton), warnIfMissed: false);
    expect(taps, 0);
    await t.pumpWidget(
      _wrap(BusyButton(label: 'Save', onPressed: () => taps++)),
    );
    await t.pump(const Duration(milliseconds: 300));
    await t.tap(find.text('Save'));
    expect(taps, 1);
  });
}
