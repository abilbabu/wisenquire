import 'package:flutter/material.dart';


class AdsmanagerScreen extends StatelessWidget {
  const AdsmanagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("ADS Manager"),
        ),
        body: const Center(
          child: Text("Ads Manager screen"),
        ),
      ),
    );
  }
}
