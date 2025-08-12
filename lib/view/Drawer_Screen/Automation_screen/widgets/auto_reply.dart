import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Settings_controller/automation_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class AutoReply extends StatefulWidget {
  const AutoReply({super.key});

  @override
  State<AutoReply> createState() => _AutoReplyState();
}

class _AutoReplyState extends State<AutoReply> {
  @override
  Widget build(BuildContext context) {
    final autocontroller = Provider.of<AutomationController>(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/automations');
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () => context.go('/automations'),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text("Auto Reply",
                  style: apptextstyle.Boldstyle(fontSize: 25.ssp)),
            ),
            const SizedBox(
              height: 10,
            ),
            const Divider(),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Currently Away", //Out Of Office Reply
                            style: apptextstyle.Regularstyle(fontSize: 15.ssp),
                          ),
                          const SizedBox(height: 5),
                          Text("When it is not working hours.",
                              style: apptextstyle.lightstyle(
                                  fontSize: 13.ssp,
                                  color: ColorConstants.lightBlack)),
                        ],
                      ),
                      trailing: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          value: autocontroller.isAutoEnabled,
                          onChanged: (value) {
                            autocontroller.toggleSwitch(value);
                          },
                        ),
                      ),
                    ),
                  ),
                  if (autocontroller.isAutoEnabled)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Away message enabled",
                            style: apptextstyle.Boldstyle(fontSize: 15.ssp),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              label: Text(" Choose Your Business Sector",
                                  style: apptextstyle.lightstyle(
                                      fontSize: 14.ssp)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 15),
                            ),
                            items: const [
                              DropdownMenuItem(
                                  value: 'text', child: Text('Text')),
                              DropdownMenuItem(
                                  value: 'document', child: Text('Document')),
                              DropdownMenuItem(
                                  value: 'image', child: Text('Image')),
                              DropdownMenuItem(
                                  value: 'video', child: Text('Video')),
                            ],
                            onChanged: (value) {},
                          )
                        ],
                      ),
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
