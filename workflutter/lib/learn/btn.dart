import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main(List<String> args) {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: IconWidget());
  }
}

class IconWidget extends StatelessWidget {
  const IconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: Text("Iconwidget")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.face,
              color: Colors.purple,
              size: 78.0,
              semanticLabel: 'Text to announce in accessibility modes',
              opticalSize: 1.02,
            ),
            SizedBox(height: 20),
            Icon(Icons.account_balance, size: 78.2, opticalSize: 0.1),
            Icon(Icons.cabin, size: 78.2, opticalSize: 0.5),
            Icon(Icons.cake, size: 78.2, opticalSize: 1.0,color: Colors.cyan,),
          ],
        ),
      ),
    );
  }
}
