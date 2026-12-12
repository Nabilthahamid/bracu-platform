import 'package:material_ui/material_ui.dart';

/// Fades and lifts its child in the first time it is scrolled into view.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({super.key, required this.child});
  final Widget child;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  ScrollPosition? _position;
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    if (!_shown) _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted || _shown) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy < MediaQuery.sizeOf(context).height * 0.95) {
      _position?.removeListener(_check);
      setState(() => _shown = true);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedSlide(
    offset: _shown ? Offset.zero : const Offset(0, 0.08),
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeOutCubic,
    child: AnimatedOpacity(
      opacity: _shown ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: widget.child,
    ),
  );
}

/// Tilts its child toward the mouse pointer. On a phone it stays still.
class PointerTilt extends StatefulWidget {
  const PointerTilt({super.key, required this.child});
  final Widget child;

  @override
  State<PointerTilt> createState() => _PointerTiltState();
}

class _PointerTiltState extends State<PointerTilt> {
  Offset _at = Offset.zero; // -1..1 from the centre

  @override
  Widget build(BuildContext context) => MouseRegion(
    onHover: (e) {
      final size = context.size;
      if (size == null || size.isEmpty) return;
      setState(() {
        _at = Offset(
          e.localPosition.dx / size.width * 2 - 1,
          e.localPosition.dy / size.height * 2 - 1,
        );
      });
    },
    onExit: (_) => setState(() => _at = Offset.zero),
    child: TweenAnimationBuilder<Offset>(
      tween: Tween(end: _at),
      duration: const Duration(milliseconds: 180),
      builder: (_, v, child) => Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(v.dy * 0.12)
          ..rotateY(-v.dx * 0.12),
        child: child,
      ),
      child: widget.child,
    ),
  );
}
