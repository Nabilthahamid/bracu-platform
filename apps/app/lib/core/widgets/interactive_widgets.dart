import 'package:material_ui/material_ui.dart';

import 'brand_widgets.dart';

/// False when the person turned on "reduce motion" (or "remove animations") on their device.
/// Every animation here checks it and shows the final state at once instead.
bool motionAllowed(BuildContext context) =>
    !MediaQuery.disableAnimationsOf(context);

/// A grey block that gently pulses. A stand-in for content that is still loading.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.width, this.height = 16, this.radius = 8});
  final double? width;
  final double height;
  final double radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (motionAllowed(context)) {
      if (!_c.isAnimating) _c.repeat(reverse: true);
    } else {
      _c.stop();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.outlineVariant;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: base.withValues(alpha: 0.35 + 0.25 * _c.value),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}

/// A few card-shaped skeletons, used instead of a bare spinner while a list loads.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    super.key,
    this.count = 5,
    this.itemHeight = 84,
    this.shrinkWrap = false,
  });
  final int count;
  final double itemHeight;

  /// True inside a page that already scrolls (a Column in a scroll view).
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      key: const Key('skeletonList'),
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: count,
      itemBuilder: (context, i) => Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Skeleton(width: 44, height: 44, radius: 14),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Skeleton(height: 14),
                    const SizedBox(height: 10),
                    Skeleton(width: itemHeight * 1.6, height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What a list shows when there is nothing to list: an icon, a short line, and (optionally)
/// the one button that fixes it.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Reveal(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconBadge(icon, size: 72),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: t.textTheme.titleMedium,
              ),
              if (message != null) ...[
                const SizedBox(height: 6),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: t.textTheme.bodyMedium?.copyWith(
                    color: t.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('emptyAction'),
                  onPressed: onAction,
                  child: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Shrinks a little while a finger or pointer is down, so a tap feels like it landed.
/// Does not take the tap itself: the child's own button or card still handles it.
class Pressable extends StatefulWidget {
  const Pressable({super.key, required this.child});
  final Widget child;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    if (!motionAllowed(context)) return widget.child;
    return Listener(
      onPointerDown: (_) => _set(true),
      onPointerUp: (_) => _set(false),
      onPointerCancel: (_) => _set(false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        scale: _down ? 0.97 : 1,
        child: widget.child,
      ),
    );
  }
}

/// Fades a list item in with a short delay that grows with its position. Only the first few
/// items animate, so scrolling a long list never replays a flood of animations.
class StaggerIn extends StatelessWidget {
  const StaggerIn({super.key, required this.index, required this.child});
  final int index;
  final Widget child;

  static const _maxAnimated = 8;

  @override
  Widget build(BuildContext context) {
    if (!motionAllowed(context) || index >= _maxAnimated) return child;
    return Reveal(
      delay: Duration(milliseconds: 45 * index),
      child: child,
    );
  }
}

/// One way to tell the person what just happened. Replaces any message still showing.
/// Give [onUndo] to offer an Undo button for an action that can be reversed.
void showFeedback(
  BuildContext context,
  String message, {
  bool isError = false,
  String? undoLabel,
  VoidCallback? onUndo,
}) {
  final m = ScaffoldMessenger.of(context);
  final scheme = Theme.of(context).colorScheme;
  m
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: isError ? scheme.onError : scheme.onInverseSurface,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? scheme.error : null,
        duration: Duration(seconds: onUndo == null ? 3 : 6),
        action: onUndo != null && undoLabel != null
            ? SnackBarAction(label: undoLabel, onPressed: onUndo)
            : null,
      ),
    );
}

/// A filled button that shows a small spinner and ignores taps while [busy].
class BusyButton extends StatelessWidget {
  const BusyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: busy ? null : onPressed,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: busy
            ? const SizedBox(
                key: ValueKey('busy'),
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            : Text(label, key: const ValueKey('label')),
      ),
    );
  }
}
