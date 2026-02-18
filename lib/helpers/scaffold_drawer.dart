import 'package:flutter/material.dart';

class SlideDrawerScaffold extends StatefulWidget {
  final Widget body; // your home page
  final Widget drawer; // drawer content
  final double drawerWidthFactor; // 0..1 (screen width)
  final double bodyScale; // scale when open (e.g., 0.92)
  final double bodyShift; // px to shift left when open
  final Duration duration;
  final Color dimColor;

  const SlideDrawerScaffold({
    super.key,
    required this.body,
    required this.drawer,
    this.drawerWidthFactor = .82,
    this.bodyScale = .92,
    this.bodyShift = 40,
    this.duration = const Duration(milliseconds: 260),
    this.dimColor = const Color(0xCC000000),
  });

  @override
  State<SlideDrawerScaffold> createState() => _SlideDrawerScaffoldState();
}

class _SlideDrawerScaffoldState extends State<SlideDrawerScaffold>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  bool get _open => _c.value > 0.01;
  void open() => _c.forward();
  void close() => _c.reverse();
  void toggle() => _open ? close() : open();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final drawerW = w * widget.drawerWidthFactor;
    final topPad = MediaQuery.of(context).padding.top;
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return GestureDetector(
      onHorizontalDragUpdate: (d) {
        final delta = d.primaryDelta ?? 0;
        _c.value += delta / drawerW; // swiping right opens (positive delta)
      },
      onHorizontalDragEnd: (d) {
        if (_c.value > 0.5 || (d.primaryVelocity ?? 0) > 500) {
          _c.forward();
        } else {
          _c.reverse();
        }
      },
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = Curves.easeOut.transform(_c.value);

          // Body transform while opening
          final scale = 1 - (1 - widget.bodyScale) * t;
          final dx = -widget.bodyShift * t;

          return Stack(
            children: [
              // 1) Dim layer behind the scaled body (so body also dims)
              if (_open)
                Positioned.fill(
                  child: Container(
                    color: widget.dimColor.withOpacity(0.45 * t),
                  ),
                ),

              // 2) Body that scales and shifts left
              Transform.translate(
                offset: Offset(dx, 0),
                child: Transform.scale(
                  scale: scale,
                  alignment: Alignment.centerLeft,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24 * t),
                    child: widget.body,
                  ),
                ),
              ),

              // 3) Tap-to-close area on the left when open
              if (_open) Positioned.fill(child: GestureDetector(onTap: close)),

              // 4) Right drawer sliding in
              Positioned(
                top: topPad + 52,
                right: -drawerW + drawerW * t,
                bottom: bottomPad + 52,
                width: drawerW,
                child: Material(
                  color: Colors.transparent,
                  elevation: 18,
                  borderRadius: BorderRadius.circular(28),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        bottomLeft: Radius.circular(28),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: widget.drawer,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

final drawerKey = GlobalKey<_SlideDrawerScaffoldState>();

// GlobalKey helpers (optional)
extension SlideDrawerHandle on GlobalKey<_SlideDrawerScaffoldState> {
  void open() => currentState?.open();
  void close() => currentState?.close();
  void toggle() => currentState?.toggle();
}
