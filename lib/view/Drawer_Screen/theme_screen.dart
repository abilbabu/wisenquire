import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/controller/AppThemeController/apptheme_controller.dart';
import 'package:wisenquire/controller/Bottamnavbar_Controller/bottomnavbar_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<AppThemeController>(context);
    final bool useSystemTheme = themeController.useSystemTheme;

    ScreenUtil.getInstance().init(context);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.read<BottomnavbarController>().setIndex(0);
        context.go('/home');
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () => context.go('/home'),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("App Theme",
                    style: apptextstyle.ExtraLightItalicstyle(fontSize: 25)),
                const SizedBox(height: 20),
                Text("Choose how you want to experience WiseNquire",
                    style: apptextstyle.ExtraLightItalicstyle(fontSize: 18)),
                const SizedBox(height: 20),
                // Theme Selection Section
                IgnorePointer(
                  ignoring: useSystemTheme,
                  child: AnimatedOpacity(
                    opacity: useSystemTheme ? 0.4 : 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Dark Theme
                        Flexible(
                          child: InkWell(
                            onTap: () {
                              themeController.setThemeMode(ThemeMode.dark);
                            },
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            child: Column(
                              children: [
                                SizedBox(
                                  child: Image.asset(
                                    ImageConstants.darkTheme,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Text(
                                  "Dark Theme",
                                  style: apptextstyle.Boldstyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),

                        // Light Theme
                        Flexible(
                          child: InkWell(
                            onTap: () {
                              themeController.setThemeMode(ThemeMode.light);
                            },
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            child: Column(
                              children: [
                                SizedBox(
                                  child: Image.asset(
                                    ImageConstants.lighttheme,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Text(
                                  "Ligth Theme",
                                  style: apptextstyle.Boldstyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                // System Theme Switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "System Theme",
                      style: apptextstyle.Boldstyle(fontSize: 18),
                    ),
                    Switch(
                      value: useSystemTheme,
                      onChanged: (value) {
                        if (value) {
                          themeController.setSystemTheme();
                        } else {
                          themeController
                              .setThemeMode(ThemeMode.light); // default
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
