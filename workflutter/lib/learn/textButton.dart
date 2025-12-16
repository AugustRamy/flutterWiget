import 'package:flutter/material.dart';
// import 'package:workflutter/learn/testeelevention.dart';

void main(List<String> args) {
  runApp(MaterialApp(home: Textbutton()));
}

class Textbutton extends StatelessWidget {
  const Textbutton({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: Text("Text Button ")),
      body: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                print("This is Text Button");
              },
              child: Text("Press me"),
            ),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                overlayColor: Colors.red,
                disabledBackgroundColor: Colors.pink,
              ),
              onPressed: () {
                print("This is Text Button");
              },
              child: Text("Press me", style: TextStyle(color: Colors.black)),
            ),
            IconButton(
              onPressed: () {
                print("This is Icon Button");
              },
              icon: Icon(Icons.home),
            ),
            IconButton(
              onPressed: () {
                print("This is Icon Star Button");
              },
              icon: Icon(Icons.star),
            ),
            IconButton(
              onPressed: () {
                print("This is Icon Male Button");
              },
              icon: Icon(Icons.male),
            ),
            IconButton(
              onPressed: () {
                print("This is Icon Facebook Button");
              },
              icon: Icon(Icons.facebook),
            ),
            OutlinedButton(
              onPressed: () {
                print("This is ouline button");
              },
              child: Text("Outline Button"),
            ),
            OutlinedButton.icon(
              onPressed: () {
                print("Print the result ");
              },
              label: Text("Outline icon button"),
              icon: Icon(Icons.account_box),
            ),
            FloatingActionButton(
              elevation: 25.0,
              onPressed: () {
                print("This is Floating Action Button");
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
