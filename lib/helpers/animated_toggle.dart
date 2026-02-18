// lib/widgets/animated_toggle.dart

import 'package:flutter/material.dart';

class AnimatedToggle extends StatefulWidget {
  final bool initial;
  final ValueChanged<bool> onChanged;
  final Color? onColor; // Custom on track color
  final Color? offColor; // Custom off track color
  final Color? onThumbColor; // Custom on thumb color
  final Color? offThumbColor; // Custom off thumb color

  const AnimatedToggle({
    super.key,
    required this.initial,
    required this.onChanged,
    this.onColor,
    this.offColor,
    this.onThumbColor,
    this.offThumbColor,
  });

  @override
  State<AnimatedToggle> createState() => _AnimatedToggleState();
}

class _AnimatedToggleState extends State<AnimatedToggle> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initial;
  }

  @override
  void didUpdateWidget(covariant AnimatedToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initial != oldWidget.initial) {
      setState(() {
        _value = widget.initial;
      });
    }
  }

  void _toggle() {
    setState(() => _value = !_value);
    widget.onChanged(_value);
  }

  @override
  Widget build(BuildContext context) {
    // Default colors if not provided
    final onTrackColor = widget.onColor ?? Color(0xff2C1810); // Yellow track
    final offTrackColor =
        widget.offColor ?? Color(0xff2C1810); // Dark grey track for off
    final onThumbColor =
        widget.onThumbColor ?? Color(0xffEBE7DC); // White knob when ON
    final offThumbColor =
        widget.offThumbColor ?? Color(0xff3F281E); // Black knob when OFF
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        width: 42,
        height: 24,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: _value ? onTrackColor : offTrackColor, // Track color changes
          borderRadius: BorderRadius.circular(100),
        ),
        child: Stack(
          children: [
            /* ---------- sliding knob -------------------- */
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              alignment: _value ? Alignment.centerRight : Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: _value
                      ? onThumbColor
                      : offThumbColor, // Knob color changes
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
