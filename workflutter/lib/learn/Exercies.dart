import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main(List<String> args) {
  runApp(MaterialApp(home: ExerciesSearchbar()));
}

class ExerciesSearchbar extends StatefulWidget {
  const ExerciesSearchbar({super.key});

  @override
  State<ExerciesSearchbar> createState() => ExerciesSearchbarState();
}

class ExerciesSearchbarState extends State<ExerciesSearchbar> {
  final TextEditingController _searchController = TextEditingController();
  bool _showClearIcon = false;
  @override
  void initState() {
    _searchController.text = "123";
    _searchController.addListener(() {
      setState(() {
        if (_searchController.text.isNotEmpty) {
          _showClearIcon = true;
        } else {
          _showClearIcon = false;
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchController.removeListener(() {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Exerciese 1 Search Bar",
          style: TextStyle(color: Colors.black, fontSize: 27),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Search your favourit item : "),
            const SizedBox(height: 15),
            TextFormField(
              controller: _searchController,
              enabled: true,
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _showClearIcon
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.yellow, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ResultScreen()),
                );
              },
              child: Text("Navigate to  Sucesss"),
            ),
            SizedBox(height: 15),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Randomuser()),
                );
              },
              child: Text("Navigator to Random User"),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Result"),
        centerTitle: true,
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Text(
          "Sucess",
          style: TextStyle(color: Colors.green, fontSize: 45),
        ),
      ),
    );
  }
}

class Randomuser extends StatefulWidget {
  const Randomuser({super.key});

  @override
  State<Randomuser> createState() => _RandomuserState();
}

class _RandomuserState extends State<Randomuser> {
  bool _isloading = true;
  bool _isError = false;
  String? _erorrDecs;
  String? _name;
  String? _email;
  @override
  void initState() {
    fetchUserInfo();
    super.initState();
  }

  Future<Map<String, dynamic>> fetchUserInfo() async {
    try {
      final apiurl = "https://randomuser.me/api/?inc=name,email";
      final response = await http.get(Uri.parse(apiurl));
      await Future.delayed(Durations.medium4);
      if (response.statusCode == 200) {
        final bodyResponse = response.body;
        final bodySerialize = jsonDecode(bodyResponse) as Map<String, dynamic>;
        final results = bodySerialize['result'];
        print("bodyresponse : $bodyResponse");
        print("Results : ${bodySerialize['results']}");
        if (results.length == 0) return {};
        final items = results[0];
        print("Item : $items");
        print(
          "  final name  ${items['name']['first']} ${items['name']['last']} ${items['name']['email']}",
        );
        final name =
            "${items['name']['little']} ${items['name']['first']}${items['name']['last']}";
        print(" Email ${items['name']['email']}");
        final email = "${items['name']['email']}";
        _name = name;
        _email = email;
        _isloading = false;
        setState(() {});
      }
      return {};
    } catch (e) {
      setState(() {
        _isloading = false;
        _isError = true;
        _erorrDecs = e.toString();
      });
      return {};
    }
  }

  _buildView() {
    if (_isError) return Center(child: Text("Erorr : $_erorrDecs"));
    if (_isloading) return Center(child: CircularProgressIndicator());
    return Column(children: [Text("Name $_name"), Text("Eamil : $_email")]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" Random User "), centerTitle: true),
      body: _buildView(),
    );
  }
}
