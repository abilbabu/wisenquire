import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/controller/AppThemeController/apptheme_controller.dart';
import 'package:wisenquire/controller/Authentication_controller/authentication_controller.dart';
import 'package:wisenquire/controller/Common_Controller/clickactioncontroller.dart';
import 'package:wisenquire/controller/Bottamnavbar_Controller/bottomnavbar_controller.dart';
import 'package:wisenquire/controller/Settings_controller/automation_controller.dart';
import 'package:wisenquire/route_services/route_services.dart';
import 'package:wisenquire/utils/app_theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
      
        ChangeNotifierProvider(
          create: (context) => AuthenticationController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ClickActioncontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => AppThemeController(),
        ),
        ChangeNotifierProvider(
          create: (context) => BottomnavbarController(),
        ),
        ChangeNotifierProvider(
          create: (context) => AutomationController(),
        ),
        ChangeNotifierProvider(
          create: (context) => Workinghourscontroller(),
        ),
         
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppThemeController>();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      themeMode: config.themeMode,
      theme: AppTheme.lighttheme,
      darkTheme: AppTheme.darktheme,
      routerConfig: router,
    );
  }
}
