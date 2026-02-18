import 'package:constructive_pathology/helpers/size_config.dart';
import 'package:flutter/material.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;
  final String bgImage;
  final double horizontalPadding;
  final bool hasTop;

  const CustomBackground({
    Key? key,
    required this.child,
    this.bgImage = 'assets/bg.png',
    this.horizontalPadding = 20,
    this.hasTop = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: hasTop ? MediaQuery.paddingOf(context).top + he(10) : 0,
        left: wi(horizontalPadding),
        right: wi(horizontalPadding),
      ),
      width: SizeConfig.screenWidth,
      height: SizeConfig.screenHeight,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(bgImage),
          alignment: Alignment.topCenter,
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
