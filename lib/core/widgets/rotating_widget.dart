import 'package:flutter/material.dart';

class RotatingWidget extends StatefulWidget {
  final bool loading;
  final double size;
  final Duration duration;
  final Widget child;

  const RotatingWidget({
    super.key,
    required this.loading,
    required this.child,
    this.size = 50.0,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  State<RotatingWidget> createState() => _RotatingWidgetState();
}

class _RotatingWidgetState extends State<RotatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    if (widget.loading) {
      _animationController.repeat();
    }
  }

  @override
  void didUpdateWidget(RotatingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    handleState(oldWidget);
  }

  void handleState(RotatingWidget oldWidget) async {
    if (widget.loading != oldWidget.loading) {
      if (widget.loading) {
        _animationController.repeat();
      } else {
        await _animationController.animateTo(1);
        _animationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animationController.value * 2.0 * 3.141592653589793238,
          child: child,
        );
      },
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: widget.child,
      ),
    );
  }
}
