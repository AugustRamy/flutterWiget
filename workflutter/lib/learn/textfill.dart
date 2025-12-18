import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(home: Textfill()));
}

class Textfill extends StatefulWidget {
  const Textfill({super.key});

  @override
  State<Textfill> createState() => _TextfillState();
}

final _formKey = GlobalKey<FormState>();

class _TextfillState extends State<Textfill> {
  bool _obscureText = true;
  String? _phone;
  String? _email;
  bool _isValidate = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Text Fill Example")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
                hintText: "12345",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.visibility),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ),
            SizedBox(height: 35),
            TextField(
              obscureText: _obscureText,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "12345",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: _obscureText
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(_obscureText ? "Password is hidden" : "Password is visible"),
            Text("Validation ", style: TextStyle(fontSize: 32)),
            SizedBox(height: 35),
            TextFormField(
              autovalidateMode: AutovalidateMode.always,
              obscureText: _obscureText,
              validator: (value) {
                print(" $value");
                if (value == null || value.isEmpty) {
                  return 'Please enter some text';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters long';
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "12345",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: _obscureText
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ),
            SizedBox(height: 15),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Text("Input ", style: TextStyle(fontSize: 15)),
                  SizedBox(height: 15),
                  Column(
                    children: [
                      TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter some text';
                          }
                          final phoneRegx = RegExp(r'^[0-9]{8,10}$');
                          if (!phoneRegx.hasMatch(value)) {
                            return 'Please enter a valid 10-digit phone number';
                          }
                          _phone = value;
                          return null;
                        },

                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Phone Number",
                          hintText: "0123456789",
                          prefixIcon: Icon(Icons.local_phone),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: _obscureText
                                ? Icon(Icons.visibility_off)
                                : Icon(Icons.visibility),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text("Email ", style: TextStyle(fontSize: 15)),

                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (email) {
                      if (email == null || email.isEmpty) {
                        return 'Please enter some text';
                      }
                      final emailRegx = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );
                      if (!emailRegx.hasMatch(email)) {
                        return 'Please enter a valid email address';
                      }
                      _email = email;
                      return null;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Email Address",
                      hintText: "example@example.com",
                      prefixIcon: Icon(Icons.email),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                        icon: _obscureText
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: _onEvlevetionbtn,
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),
            !_isValidate
                ? SizedBox.shrink()
                : Text("Phone: $_phone , Email: $_email"),
          ],
        ),
      ),
    );
  }

  _issValidate({required bool isvalidateContainvalue}) {
    setState(() {
      _isValidate = isvalidateContainvalue;
    });
  }

  _onEvlevetionbtn() {
    if (_formKey.currentState?.validate() == false) return;
    print("is form key $_formKey");
    _issValidate(isvalidateContainvalue: false);
    print(" Phone number $_phone ");
    print(" Email address $_email ");
    _issValidate(isvalidateContainvalue: true);
  }
}
