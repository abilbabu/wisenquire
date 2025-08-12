import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Settings_controller/automation_controller.dart';
import 'package:wisenquire/dummy_db.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class Timezone extends StatefulWidget {
  const Timezone({super.key});

  @override
  State<Timezone> createState() => _TimezoneState();
}

class _TimezoneState extends State<Timezone> {
  @override
  Widget build(BuildContext context) {
    final timezonecontroller = Provider.of<AutomationController>(context);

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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Timezone", style: apptextstyle.Boldstyle(fontSize: 25.ssp)),
              const SizedBox(
                height: 30,
              ),
              Theme(
                data: Theme.of(context).copyWith(
                  canvasColor: ColorConstants.lightcolor, // Dropdown background
                ),
                child: DropdownButtonFormField<String>(
                  value: timezonecontroller.timezone,
                  decoration: InputDecoration(
                    label: Text("Timezone",
                        style: apptextstyle.lightstyle(fontSize: 14.ssp)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
                  ),
                  items: DummyDb.timezones.map((timezone) {
                    return DropdownMenuItem(
                      value: timezone,
                      child: Text(
                        timezone,
                        style: apptextstyle.Italicstyle(fontSize: 14.ssp),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      timezonecontroller.getTimezone(value);
                    }
                  },
                  validator: (value) =>
                      value == null ? 'Timezone is required' : null,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor:
                        WidgetStateProperty.all(ColorConstants.primarycolor),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    )),
                    elevation: WidgetStateProperty.all(15),
                  ),
                  onPressed: () {
                    // Show an alert dialog when the button is pressed
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: ColorConstants.lightcolor,
                        title: const Text("Confirm Time Zone",
                            style: TextStyle(
                                fontStyle: FontStyle.italic,
                                color: ColorConstants.whitecolor)),
                        content: Text(
                          "You have selected the timezone: ${timezonecontroller.timezone}.Do you want to confirm?",
                          style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              color: ColorConstants.whitecolor),
                        ),
                        actions: <Widget>[
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all(
                                  ColorConstants.primarycolor),
                              shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )),
                              elevation: WidgetStateProperty.all(10),
                            ),
                            onPressed: () {},
                            child: Text("Okay",
                                style: apptextstyle.lightstyle(
                                    fontSize: 16.ssp,
                                    color: ColorConstants.whitecolor)),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text("Save",
                      style: apptextstyle.Regularstyle(
                          fontSize: 16.ssp, color: ColorConstants.whitecolor)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
