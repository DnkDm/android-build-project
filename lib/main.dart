import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/color_provider.dart';
import 'helpers/notify.dart';
import 'helpers/size_config.dart';
import 'providers/issues_provider.dart';
import 'routers/router_conf.dart';

late SharedPreferences mySharedPreferences;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  mySharedPreferences = await SharedPreferences.getInstance();
  //Notify.init();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ColorProvider()),
        ChangeNotifierProvider(create: (_) => IssuesProvider()),
      ],
      child: Consumer<ColorProvider>(
        builder: (context, colors, _) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            themeMode: colors.isDark ? ThemeMode.dark : ThemeMode.light,
            routerConfig: RouterConf.goRouter,

            builder: (context, child) {
              // safe to init after MediaQuery exists
              SizeConfig().init(context);

              // WidgetsBinding.instance.addPostFrameCallback((_) {
              //   final sp = context.watch<SettingsProvider>();
              //   final cp = context.watch<ColorProvider>();
              //   sp.attachColorProvider(cp);
              // });

              return child!;
            },
          );
        },
      ),
    );
  }
}
