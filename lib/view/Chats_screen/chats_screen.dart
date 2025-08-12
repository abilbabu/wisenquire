import 'package:flutter/material.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // context.read<BottomnavbarController>().setIndex(0);
        // context.go('/home');
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: InkWell(
              onTap: () {
                // context.go("/profile");
              },
              child: Icon(Icons.more_vert)),
        ),
        body: Container(
          child: Center(
            child: Text("Chats screen"),
          ),
        ),
      ),
    );
  }
}
