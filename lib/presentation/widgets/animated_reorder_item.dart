import 'package:material_ui/material_ui.dart';

/// Animates a list item that changed its index, so it slides from its old
/// position to the new one.
class AnimatedReorderItem extends StatefulWidget {
  const AnimatedReorderItem({
    super.key,
    required this.index,
    required this.itemHeight,
    required this.animate,
    required this.child,
  });

  final int index;
  final double itemHeight;
  final bool animate;
  final Widget child;

  @override
  State<AnimatedReorderItem> createState() => _AnimatedReorderItemState();
}

class _AnimatedReorderItemState extends State<AnimatedReorderItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  double _startOffset = 0;

  @override
  void didUpdateWidget(covariant AnimatedReorderItem oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.animate &&
        oldWidget.animate &&
        oldWidget.index != widget.index) {
      // Continue from the current visual position if moved before previous animation finished
      final remainingOffset = _startOffset * (1 - _animation.value);
      final renderBox = context.findRenderObject();
      final itemExtent = renderBox is RenderBox && renderBox.hasSize
          ? renderBox.size.height
          : widget.itemHeight;
      _startOffset =
          remainingOffset + (oldWidget.index - widget.index) * itemExtent;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _animation,
    builder: (context, child) => Transform.translate(
      offset: Offset(0, _startOffset * (1 - _animation.value)),
      // prevent tap on moving tile
      transformHitTests: false,
      child: child,
    ),
    child: widget.child,
  );
}
