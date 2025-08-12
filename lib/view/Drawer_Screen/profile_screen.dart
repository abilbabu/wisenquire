import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    List<ChartData> chartData = [
      ChartData('Runnig Projects', 25),
      ChartData('Projects on Hold', 40),
    ]; // dummy data
    final List<ChartData> dummmydata = [
      ChartData('Campaigns Running', 05),
      ChartData('Ads Running ', 12),
      ChartData('Broadcasts Running', 06),
    ];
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Profile",
                    style:
                        apptextstyle.ExtraLightItalicstyle(fontSize: 25.ssp)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Stack(alignment: Alignment.center, children: [
                      const CircleAvatar(
                        radius: 40,
                      ),
                      IconButton(
                          onPressed: () {},
                          icon: const HugeIcon(
                              icon: HugeIcons.strokeRoundedImage03)),
                    ]),
                    const SizedBox(
                      width: 20,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Name",
                            style: apptextstyle.Boldstyle(fontSize: 17.ssp)),
                        const SizedBox(
                          height: 5,
                        ),
                        Text("life123456@text.com",
                            style: apptextstyle.Regularstyle(fontSize: 15.ssp)),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                // const Divider(),
                const SizedBox(
                  height: 10,
                ),
                Text("company name",
                    style: apptextstyle.Mediumstyle(fontSize: 15.ssp)),
                const SizedBox(
                  height: 5,
                ),
                Text("WhatsApp Number",
                    style: apptextstyle.Mediumstyle(fontSize: 15.ssp)),
                const SizedBox(
                  height: 5,
                ),
                Text("Company Website",
                    style: apptextstyle.Mediumstyle(fontSize: 15.ssp)),
                const SizedBox(
                  height: 10,
                ),
                const Divider(),
                const SizedBox(
                  height: 10,
                ),
                Text("Projects Details",
                    style: apptextstyle.Boldstyle(fontSize: 20.ssp)),
                const SizedBox(
                  height: 10,
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text("05",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Total Projects",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                        Column(
                          children: [
                            Text("04",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Runnig Projects",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                        Column(
                          children: [
                            Text("01",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Projects on hold",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.width * 0.5,
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: SfCircularChart(
                        legend: Legend(
                          isVisible: true,
                          position: LegendPosition.right,
                          textStyle: TextStyle(
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                        series: <CircularSeries>[
                          RadialBarSeries<ChartData, String>(
                              dataSource: chartData,
                              xValueMapper: (ChartData data, _) => data.x,
                              yValueMapper: (ChartData data, _) => data.y,
                              cornerStyle: CornerStyle.bothCurve)
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(
                  height: 10,
                ),
                Column(
                  children: [
                    Text(" Live Activity ",
                        style: apptextstyle.Boldstyle(fontSize: 20.ssp)),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text("05",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Campaigns Running",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                        Column(
                          children: [
                            Text("12",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Ads Running ",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                        Column(
                          children: [
                            Text("06",
                                style:
                                    apptextstyle.Boldstyle(fontSize: 20.ssp)),
                            Text("Broadcasts Running",
                                style:
                                    apptextstyle.lightstyle(fontSize: 14.ssp)),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                        height: MediaQuery.of(context).size.width * 0.5,
                        width: MediaQuery.of(context).size.width * 0.9,
                        child: SfCircularChart(
                            legend: Legend(
                              isVisible: true,
                              position: LegendPosition.right,
                              textStyle: TextStyle(
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.color,
                              ),
                            ),
                            series: <CircularSeries>[
                              PieSeries<ChartData, String>(
                                  dataSource: dummmydata,
                                  xValueMapper: (ChartData data, _) => data.x,
                                  yValueMapper: (ChartData data, _) => data.y)
                            ]))
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChartData {
  ChartData(
    this.x,
    this.y,
  );
  final String x;
  final double? y;
}
