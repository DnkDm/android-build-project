import 'package:constructive_pathology/helpers/size_config.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap; // ← nullable
  final double scale;
  final Duration duration;
  final Color? color;
  final Color? disColor;
  final double borderRadius;
  final double height;
  final double width;
  final double paddingHoriz;
  final bool enabled;
  final Alignment? alignment;
  final bool hasShadow;

  const CustomButton({
    super.key,
    required this.child,
    required this.onTap,
    this.scale = 0.97,
    this.duration = const Duration(milliseconds: 100),
    this.color,
    this.disColor,
    this.borderRadius = 8,
    this.height = 43,
    this.width = double.infinity,
    this.enabled = true,
    this.alignment,
    this.paddingHoriz = 24,
    this.hasShadow = false,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;

  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(
      vsync: this,
      lowerBound: widget.scale,
      upperBound: 1.0,
      duration: widget.duration,
      reverseDuration: widget.duration,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  void _down(TapDownDetails _) => _ctl.reverse();
  void _up(TapUpDetails _) => _ctl.forward();

  @override
  Widget build(BuildContext context) {
    final bg = widget.color ?? const Color(0xff3CC35C);
    final bgDisabled = bg.withOpacity(.3);

    return GestureDetector(
      onTap: widget.enabled ? widget.onTap : null,
      onTapDown: widget.enabled ? _down : null,
      onTapUp: widget.enabled ? _up : null,
      onTapCancel: widget.enabled ? () => _ctl.forward() : null,
      child: ScaleTransition(
        scale: _ctl,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: wi(widget.paddingHoriz)),
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            color: widget.enabled ? bg : (widget.disColor ?? bgDisabled),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: widget.hasShadow
                ? [
                    BoxShadow(
                      color: Color(0xFF15A675).withOpacity(0.4),
                      blurRadius: 10,
                      offset: Offset(3, 6),
                    ),
                  ]
                : null,
          ),
          alignment: widget.alignment ?? Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}
