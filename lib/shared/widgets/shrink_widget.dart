import 'package:flutter/material.dart';

///You can apply shrinking effect on tapping of any widget by wrapping the child widget with this [ShrinkWidget]
class ShrinkWidget extends StatefulWidget {
  ///Required - Can use any type of widget as a child
  final Widget child;

  ///Optional - Define a callback function for the child widget
  final VoidCallback? onPressed;

  ///Apply corner radius to be applied to the shadow that will appear if the elevation value was provided
  ///
  ///Default value is = 8.0
  final double cornerRadius;

  ///Can apply elevation to the child widget which will cast a shadow to give the child widget floating effect
  ///
  ///Default value is = 0.0 - No Elevation
  final double elevation;

  final String tooltip;

  const ShrinkWidget({
    super.key,
    required this.child,
    this.onPressed,
    this.cornerRadius = 8.0,
    this.elevation = 0.0,
    this.tooltip = "",
  });

  @override
  State<ShrinkWidget> createState() => _ShrinkWidgetState();
}

class _ShrinkWidgetState extends State<ShrinkWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onPressed == null) return;
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onPressed == null) return;
    _controller.reverse();
  }

  void _onTapCancel() {
    if (widget.onPressed == null) return;
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: () {
          if (widget.onPressed == null) return;
          _controller.forward();
          Future.delayed(const Duration(milliseconds: 80)).then((value) {
            _controller.reverse();
            widget.onPressed?.call();
          });
        },
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Material(
            color: (widget.elevation == 0) ? Colors.transparent : null,
            borderRadius: BorderRadius.circular(widget.cornerRadius),
            elevation: widget.elevation,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
