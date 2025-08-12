import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/controller/Bottamnavbar_Controller/bottomnavbar_controller.dart';
import 'package:wisenquire/view/AdsManager_screen/adsmanager_screen.dart';
import 'package:wisenquire/view/Chats_screen/chats_screen.dart';
import 'package:wisenquire/view/Contact_screen/contact_screen.dart';
import 'package:wisenquire/view/Home_screen/home_screen.dart';

class BottomnavbarScreen extends StatelessWidget {
  final Widget child;
  BottomnavbarScreen({super.key, required this.child});
  

  final List<Widget> screen = [
    const HomeScreen(),
    const ChatsScreen(),
    const ContactScreen(),
    const AdsmanagerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<BottomnavbarController>(
      builder: (context, navController,value) => Scaffold(
        extendBody: true,
        body: child,
        bottomNavigationBar: Container(
          color: Colors.transparent,
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            currentIndex: navController.currentIndex,

           onTap: (index) {
           context.read<BottomnavbarController>().setIndex(index);
            switch (index) {
              case 0:
                context.go('/home');
                break;
              case 1:
                context.go('/chat');
                break;
              case 2:
                context.go('/contact');
                break;
              case 3:
                context.go('/adsmanager');
                break;
            }
          },
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: "Contact"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.ads_click), label: "ADS Manager"),
            ],
          ),
        ),
      ),
    );
  }
}
