import 'package:flutter/material.dart';
import 'package:zego_calling/call/one_to_one_video_call.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  final callIDTextCtrl = TextEditingController(text: "testCallID");
  final userNameTextCtrl = TextEditingController(text: "testCallID");

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                spacing: 8.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: callIDTextCtrl,
                    decoration:
                        const InputDecoration(labelText: "Write here a id"),
                  ),
                  TextFormField(
                    controller: userNameTextCtrl,
                    decoration:
                        const InputDecoration(labelText: "And your username"),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                      return OneToOneVideoCall(
                        callID: callIDTextCtrl.text,
                        userName: userNameTextCtrl.text,
                      );
                    }),
                  );
                },
                child: const Text("call"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
