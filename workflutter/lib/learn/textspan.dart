import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Text Span"),
        ),
        body: Center(
          child: Text.rich(
            TextSpan(
              text: "Today is Tuesday\n",
              style: const TextStyle(
                fontSize: 24,
                color: Colors.cyan,
              ),
              children: [
                const TextSpan(
                  text: "Tomorrow is Wednesday\n",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.blueGrey,
                  ),
                ),
                TextSpan(
                  text: "Yesterday is Monday",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.pinkAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
