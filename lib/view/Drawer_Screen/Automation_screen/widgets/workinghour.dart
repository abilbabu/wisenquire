import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Settings_controller/automation_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class Workinghour extends StatefulWidget {
  const Workinghour({super.key});

  @override
  State<Workinghour> createState() => _WorkinghourState();
}

class _WorkinghourState extends State<Workinghour> {
  @override
  Widget build(BuildContext context) {
    final timecontoller = Provider.of<Workinghourscontroller>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Woking Hours",
                    style: apptextstyle.Boldstyle(fontSize: 25.ssp)),
                const SizedBox(
                  height: 20,
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Monday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Tuesday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Wednesday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Thursday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Friday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Saturday",
                ),
                Daysection(
                  timecontoller: timecontoller,
                  isDarkMode: isDarkMode,
                  day: "Sunday",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Daysection extends StatelessWidget {
  const Daysection(
      {super.key,
      required this.timecontoller,
      required this.isDarkMode,
      required this.day});

  final Workinghourscontroller timecontoller;
  final bool isDarkMode;

  final String day;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              day,
              style: apptextstyle.ExtraLightItalicstyle(fontSize: 18),
            ),
            Transform.scale(
              scale: 0.8,
              child: Switch(
                value: timecontoller.getSwitchValue(day),
                onChanged: (value) {
                  timecontoller.toggleSwitch(day, value);
                },
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        if (timecontoller.getSwitchValue(day)) ...[
          TimeSelectionWidget(
              fromTimeController: timecontoller,
              toTimeController: timecontoller,
              isDarkMode: isDarkMode),
          const SizedBox(height: 20),
        ]
      ],
    );
  }
}

class TimeSelectionWidget extends StatelessWidget {
  const TimeSelectionWidget({
    super.key,
    required this.fromTimeController,
    required this.toTimeController,
    required this.isDarkMode,
  });

  final Workinghourscontroller fromTimeController;
  final Workinghourscontroller toTimeController;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Timepicker(
          timecontoller: fromTimeController,
          isDarkMode: isDarkMode,
          label: 'From',
        ),
        const SizedBox(height: 14),
        Timepicker(
          timecontoller: toTimeController,
          isDarkMode: isDarkMode,
          label: 'to',
        ),
      ],
    );
  }
}

class Timepicker extends StatelessWidget {
  const Timepicker({
    super.key,
    required this.isDarkMode,
    required this.timecontoller,
    required this.label,
  });

  final bool isDarkMode;
  final Workinghourscontroller timecontoller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final TimeOfDay? pickedTime = await showTimePicker(
          context: context,
          initialTime: timecontoller.selectedTime,
          builder: (BuildContext context, Widget? child) {
            return Theme(
              data: isDarkMode
                  ? ThemeData.dark().copyWith(
                      colorScheme: ColorScheme.dark(
                        primary: Colors.blue, // Change as needed
                        onPrimary: Colors.white,
                        surface: Colors.grey[800]!,
                        onSurface: Colors.white,
                      ),
                    )
                  : ThemeData.light().copyWith(
                      colorScheme: const ColorScheme.light(
                        primary: Colors.blue,
                        onPrimary: Colors.white,
                        surface: Colors.white,
                        onSurface: Colors.black,
                      ),
                    ),
              child: child!,
            );
          },
        );

        if (pickedTime != null) {
          timecontoller.updateTime(pickedTime);
          print('Selected time: ${pickedTime.format(context)}');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(
            color: isDarkMode
                ? ColorConstants.whitecolor
                : ColorConstants.blackcolor,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: apptextstyle.lightstyle(fontSize: 12),
                ),
                Text(
                  timecontoller.formattedTime,
                  style: apptextstyle.lightstyle(fontSize: 16),
                )
              ],
            ),
            const Icon(Icons.access_time)
          ],
        ),
      ),
    );
  }
}
