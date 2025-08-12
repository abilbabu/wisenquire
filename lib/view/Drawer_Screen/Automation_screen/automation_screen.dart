import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Settings_controller/automation_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class AutomationScreen extends StatelessWidget {
  const AutomationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final holidaycontroller = Provider.of<AutomationController>(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () => context.go('/home'),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Text("Automations",
                  style: apptextstyle.Boldstyle(fontSize: 25.ssp)),
            ),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text("Business settings",
                        style: apptextstyle.Mediumstyle(
                            fontSize: 15.ssp, color: ColorConstants.greycolor)),
                  ),
                  InkWell(
                    onTap: () => context.go("/timezone"),
                    child: ListTile(
                      title: Text(
                        "Timezone",
                        style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("GMT+08:00 ",
                              style: apptextstyle.lightstyle(
                                  fontSize: 15.ssp,
                                  color: ColorConstants.lightBlack)),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 15.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => context.go("/workinghour"),
                    child: ListTile(
                      title: Text(
                        "Working Hours",
                        style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 15.h,
                      ),
                    ),
                  ),
                  ListTile(
                    title: Text(
                      "Holiday Mode",
                      style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                    ),
                    trailing: Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: holidaycontroller.isHolidayMode,
                        onChanged: (value) {
                          holidaycontroller.toggleHolidayMode(value);
                        },
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      return context.go("/autoreply");
                    },
                    child: ListTile(
                      title: Text(
                        "Auto Replies",
                        style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 15.h,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Text("Advanced Rules",
                        style: apptextstyle.Mediumstyle(
                            fontSize: 15.ssp, color: ColorConstants.greycolor)),
                  ),
                  ListTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Customer Service is Offline",
                          style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            "When there are no operators online during working hours.",
                            style: apptextstyle.lightstyle(
                                fontSize: 13.ssp,
                                color: ColorConstants.lightBlack)),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Off ",
                            style: apptextstyle.lightstyle(
                                fontSize: 15.ssp,
                                color: ColorConstants.lightBlack)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.h,
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Customer Does Not Respond",
                          style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            "When chats is not solved, is about to exprie and the customer has not responded.",
                            style: apptextstyle.lightstyle(
                                fontSize: 13.ssp,
                                color: ColorConstants.lightBlack)),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Off ",
                            style: apptextstyle.lightstyle(
                                fontSize: 15.ssp,
                                color: ColorConstants.lightBlack)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.h,
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Expired or Closed Chat",
                          style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            "When a new message is received on an Expired or Solved chat, assign the chat to last assignee instead of Bot.",
                            style: apptextstyle.lightstyle(
                                fontSize: 13.ssp,
                                color: ColorConstants.lightBlack)),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Off ",
                            style: apptextstyle.lightstyle(
                                fontSize: 15.ssp,
                                color: ColorConstants.lightBlack)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.h,
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Advanced Out Of Office",
                          style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            "When it is not working hours, always sent Out of Office message even if keyword match is found.",
                            style: apptextstyle.lightstyle(
                                fontSize: 13.ssp,
                                color: ColorConstants.lightBlack)),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Off ",
                            style: apptextstyle.lightstyle(
                                fontSize: 15.ssp,
                                color: ColorConstants.lightBlack)),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.h,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
