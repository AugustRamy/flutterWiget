// import 'dart:math'; // Import math for random numbers
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'State vs Notifier',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const ComparisonPage(),
//     );
//   }
// }

// class ComparisonPage extends StatefulWidget {
//   const ComparisonPage({super.key});

//   @override
//   State<ComparisonPage> createState() => _ComparisonPageState();
// }

// class _ComparisonPageState extends State<ComparisonPage> {
//   int _setStateCounter = 0;
//   final ValueNotifier<int> _valueNotifier = ValueNotifier<int>(0);

//   // Helper to generate a random pastel color
//   Color _getRandomColor() {
//     return Color(
//       (math.Random().nextDouble() * 0xFFFFFF).toInt(),
//     ).withOpacity(1.0);
//   }

//   @override
//   void dispose() {
//     _valueNotifier.dispose();
//     super.dispose();
//   }

//   void _incrementSetState() {
//     setState(() {
//       _setStateCounter++;
//     });
//   }

//   void _incrementValueNotifier() {
//     _valueNotifier.value++;
//   }

//   @override
//   Widget build(BuildContext context) {
//     // VISUAL PROOF:
//     // Capture a random color. If this variable changes on screen,
//     // it implies this ENTIRE build method ran again.
//     final Color parentBuildColor = _getRandomColor();

//     print("🔴 REBUILDING ENTIRE PAGE (setState Triggered) 🔴");

//     return Scaffold(
//       appBar: AppBar(title: const Text("setState vs ValueListenable")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [

//             // CONTROL: The Parent Background
//             // If this circle changes color, the whole page rebuilt.
//             Container(
//               height: 50,
//               width: 50,
//               decoration: BoxDecoration(
//                 color: parentBuildColor,
//                 shape: BoxShape.circle,
//               ),
//               child: const Center(
//                 child: Text("Parent", style: TextStyle(fontSize: 10)),
//               ),
//             ),

//             // --------------------------------------------------
//             // APPROACH 1: setState
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.red, width: 2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "setState Scope",
//                     style: TextStyle(
//                       color: Colors.red,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     "$_setStateCounter",
//                     style: const TextStyle(fontSize: 40),
//                   ),
//                   ElevatedButton(
//                     onPressed: _incrementSetState,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red,
//                     ),
//                     child: const Text(
//                       "Increment (Changes Parent Color)",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // --------------------------------------------------
//             // APPROACH 2: ValueListenableBuilder
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.green, width: 2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "ValueListenable Scope",
//                     style: TextStyle(
//                       color: Colors.green,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   ValueListenableBuilder<int>(
//                     valueListenable: _valueNotifier,
//                     builder: (context, value, child) {
//                       // VISUAL PROOF:
//                       // This color is generated ONLY when this specific builder runs.
//                       final Color localBuildColor = _getRandomColor();
//                       print("🟢 Rebuilding ValueListenable scope 🟢");

//                       return Container(
//                         padding: const EdgeInsets.all(10),
//                         color: localBuildColor,
//                         child: Text(
//                           "$value",
//                           style: const TextStyle(
//                             fontSize: 40,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 10),
//                   ElevatedButton(
//                     onPressed: _incrementValueNotifier,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                     ),
//                     child: const Text(
//                       "Increment (Keeps Parent Color)",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
