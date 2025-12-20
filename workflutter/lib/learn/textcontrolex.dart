// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// //fix api
// // import 'package:http/http.dart' as http;

// void main(List<String> args) {
//   runApp(MaterialApp(home: ExerciseSearchbar()));
// }

// class ExerciseSearchbar extends StatefulWidget {
//   const ExerciseSearchbar({super.key});

//   @override
//   State<ExerciseSearchbar> createState() => _ExerciseSearchbarState();
// }

// class _ExerciseSearchbarState extends State<ExerciseSearchbar> {
//   final TextEditingController _searchController = TextEditingController();
//   bool _showClearIcon = false;
//   @override
//   void initState() {
//     _searchController.text = '123';
//     _searchController.addListener(() {
//       setState(() {
//         if (_searchController.text.isNotEmpty) {
//           _showClearIcon = true;
//         } else {
//           _showClearIcon = false;
//         }
//       });
//     });
//     super.initState();
//   }
//   @override
//   void depose(){
//     _searchController.dispose();
//     _searchController.removeListener(() {});
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Exercise Search Bar')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             const Text('Search for Exercises'),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _searchController,
//               enabled: true,
//               decoration: InputDecoration(
//                 hintText: 'Enter exercise name',
//                 prefixIcon: const Icon(Icons.search),
//                 suffixIcon: _showClearIcon
//                     ? IconButton(
//                         icon: const Icon(Icons.clear),
//                         onPressed: () {
//                           _searchController.clear();
//                         },
//                       )
//                     : null,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(50),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(50),
//                   borderSide: const BorderSide(color: Colors.blue),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(50),
//                   borderSide: const BorderSide(color: Colors.green),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => ResultScreen()),
//                 );
//               },
//               child: const Text('Search'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class ResultScreen extends StatefulWidget {
//   const ResultScreen({super.key});

//   @override
//   State<ResultScreen> createState() => _ResultScreenState();
// }

// class _ResultScreenState extends State<ResultScreen> {
//   @override
//   void initState() {
//     print("initstate => ResultScreen");
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Result"),
//         centerTitle: true,
//         leading: BackButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Center(
//         child: Text(
//           "Sucees",
//           style: TextStyle(color: Colors.cyan, fontSize: 45),
//         ),
//       ),
//     );
//   }
// }


// class RadomUser extends StatefulWidget {
//   const RadomUser({super.key});

//   @override
//   State<RadomUser> createState() => _RadomUserState();
// }

// class _RadomUserState extends State<RadomUser> {
//   @override
//   Widget build(BuildContext context) {
//     bool _isloading = true;
//     bool _isError = false;
//     String? _erroDoesc;
//     String? _name;
//     String? _email;

//     @override
//     void initState(){
//       fectInfouser();
//       super.initState();
//     }
//     Future<Map<String,dynamic>> fectInfouser() async{ 
//       try{
//         final apiUrl = "https://randomuser.me/api/?inc=name,email";
//         final response = await http.get(Uri.parse(apiUrl));
//         await.Future.delayed(Duration.medium4);
//         if (response.statusCode ==200){
//           final bodyResponse = response.body;
//           final bodySerialize =  jsonDecode(bodyResponse) as Map<String,dynamic>;
//           final results = bodySerialize['results'];
//           print("bodyResponse = $bodyResponse");
//           print("result = ${bodySerialize['results']}");
//           if (results.lenght == 0) return{};
//           final iteams = results[0];
//           print("items : $iteams");

//         }
//       }
//       catch{

//       }
//     }
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Randaom User"),
//         centerTitle: true,
//       ),
//     );
//   }
// }
