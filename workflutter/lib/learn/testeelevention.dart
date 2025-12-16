import 'package:flutter/material.dart';

// import 'package:workflutter/learn/returnsca.dart';
void main(List<String> args) {
  runApp(MaterialApp(home: Eleven()));
}

void onPressed() {
  print("This is Elevated Button");
}

class Eleven extends StatelessWidget {
  const Eleven({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Elevent Button")),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                onPressed();
              },
              child: Text("press me"),
            ),
            ElevatedButton(
              onPressed: () {
                print("This is medjj");
              },
              child: Text("This is me"),
            ),
            ElevatedButton(
              onPressed: () {
                print("This is me");
              },
              child: Text("This is me rosaria"),
            ),
            ElevatedButton(
              onPressed: () {
                print("This is Buttn");
              },
              child: Text("This is me"),
            ),
            ElevatedButton(
              onPressed: () {
                print("This is Buttn");
              },
              child: Text("Button"),
            ),
            ElevatedButton(
              onFocusChange: (value) {
                print("This is Buttn long press");
              },

              onPressed: () {
                print("This is Buttn");
              },
              child: Text("Button"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onFocusChange: (value) {
                print("This is focus change");
              },
              onPressed: () {
                print("This is Focus Change Button");
              },
              child: Text("Focus Change"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(vertical: 13, horizontal: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
