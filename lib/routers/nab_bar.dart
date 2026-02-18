import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '/helpers/size_config.dart';
import 'router_const.dart';

class StackNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const StackNavBar({super.key, required this.navigationShell});

  int get _current => navigationShell.currentIndex;

  void _go(int i) {
    navigationShell.goBranch(i, initialLocation: i == _current);
  }

  static const _icon1 = 'assets/icon1.png';
  static const _icon2 = 'assets/icon2.png';
  static const _icon3 = 'assets/icon3.png';
  static const _icon4 = 'assets/icon4.png';
  static const _searchIcon = 'assets/search.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B3B3B),
      body: navigationShell,
      bottomNavigationBar: _BottomBar(current: _current, onGo: _go),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.current, required this.onGo});

  final int current;
  final void Function(int) onGo;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: he(56),
      margin: EdgeInsets.only(
        left: wi(16),
        right: wi(16),
        bottom: MediaQuery.of(context).padding.bottom + he(12),
      ),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: he(4)),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavIcon(
                    asset: StackNavBar._icon1,
                    selected: current == 0,
                    onTap: () => onGo(0),
                  ),
                  _NavIcon(
                    asset: StackNavBar._icon2,
                    selected: current == 1,
                    onTap: () => onGo(1),
                  ),
                  _NavIcon(
                    asset: StackNavBar._icon3,
                    selected: current == 2,
                    onTap: () => onGo(2),
                  ),
                  _NavIcon(
                    asset: StackNavBar._icon4,
                    selected: current == 3,
                    onTap: () => onGo(3),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: wi(16)),
          _SearchButton(asset: StackNavBar._searchIcon),
        ],
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    required this.asset,
    required this.selected,
    required this.onTap,
  });

  final String asset;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(wi(8)),
        child: Image.asset(
          asset,
          width: wi(24),
          height: wi(24),
          fit: BoxFit.contain,
          color: selected ? Color(0xffEAAA16) : Colors.white.withOpacity(0.2),
          errorBuilder: (_, __, ___) => Icon(
            Icons.circle,
            size: wi(24),
            color: selected ? Color(0xffEAAA16) : Colors.white.withOpacity(0.2),
          ),
        ),
      ),
    );
  }
}

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(RouterConst.search);
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: wi(48),
        height: wi(48),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Image.asset(
            asset,
            width: wi(24),
            height: wi(24),
            fit: BoxFit.contain,
            color: Colors.white,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.search, size: wi(24), color: Colors.white),
          ),
        ),
      ),
    );
  }
}
