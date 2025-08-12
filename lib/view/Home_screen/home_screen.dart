import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      drawer: _buildDrawerSection(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(15),
              child: InkWell(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedUserCircle02,
                  size: 25.h,
                ),
              ),
            );
          },
        ),
        title: const Text("WiseNquire"),
        actions: [
          Container(
            decoration: BoxDecoration(
                            border: Border.all(
                              color: isDarkMode
                                  ? ColorConstants.whitecolor
                                  : ColorConstants.blackcolor,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
              child: Text("+ AED 155"),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: const Center(
        child: Text("Home screen"),
      ),
    );
  }

  Widget _buildDrawerSection() {
    return Drawer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        children: [
          DrawerHeader(
            child: InkWell(
              onTap: () {
                context.go("/profile");
              },
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Profile",
                      style: apptextstyle.Regularstyle(fontSize: 20.h),
                    ),
                    SizedBox(height: 15.h),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 40,
                          child: Center(
                            child: Icon(Icons.add_a_photo, size: 20),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Name",
                                  style:
                                      apptextstyle.Boldstyle(fontSize: 16.ssp)),
                              Text("Email id",
                                  style: apptextstyle.SemiBoldstyle(
                                      fontSize: 14.ssp)),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Icon(Icons.arrow_forward_ios, size: 20.h),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () => context.go("/automations"),
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedRobot01,
                size: 25.h,
              ),
              title: Text(
                "Automations",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedAspectRatio,
                size: 25.h,
              ),
              title: Text(
                "Templates",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedFileMinus,
                size: 25.h,
              ),
              title: Text(
                "Projects",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedLanguageSkill,
                size: 25.h,
              ),
              title: Text(
                "App Language",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () => context.go("/theme"),
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedPaintBrush04,
                size: 25.h,
              ),
              title: Text(
                "Theme Preferences",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedSecurityCheck,
                size: 25.h,
              ),
              title: Text(
                "Security",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedNotification01,
                size: 25.h,
              ),
              title: Text(
                "Notification",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedMentoring,
                size: 25.h,
              ),
              title: Text(
                "Help & Support Access",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              //
            },
            child: ListTile(
              leading: HugeIcon(
                icon: HugeIcons.strokeRoundedCommentAdd01,
                size: 25.h,
              ),
              title: Text(
                "Submit Feedback",
                style: apptextstyle.Regularstyle(fontSize: 15.ssp),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20.h,
              ),
            ),
          ),
          const Divider(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 1.w,
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: SizedBox(
                  child: ElevatedButton(
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                      elevation: WidgetStateProperty.all(15),
                    ),
                    onPressed: () async {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      await prefs.clear();
                      context.go("/login");
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Logout",
                          style: apptextstyle.Regularstyle(
                              fontSize: 15.ssp,
                              color: ColorConstants.whitecolor),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Icon(Icons.logout,
                            size: 20.h, color: ColorConstants.whitecolor)
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
