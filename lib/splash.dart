import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'helpers/size_config.dart';
import 'main.dart';
import 'routers/router_const.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _checkAndNavigate();
  }

  Future<void> _checkAndNavigate() async {
    // Небольшая задержка для показа splash screen
    await Future.delayed(Duration(seconds: 2));

    if (!mounted) return;

    GoRouter.of(context).goNamed(RouterConst.errors);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B3B3B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Image.asset(
              'assets/splash.png',
              fit: BoxFit.contain,
              width: SizeConfig.screenWidth!,
              height: SizeConfig.screenWidth!,
            ),

            Spacer(),
            CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            SizedBox(height: he(40)),
          ],
        ),
      ),
    );
  }
}
