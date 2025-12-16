import 'package:flutter/material.dart';

void main() {
  runApp(const ThemeApp());
}

// 1. Parent Widget (Stateful) to hold the theme state
class ThemeApp extends StatefulWidget {
  const ThemeApp({super.key});

  @override
  State<ThemeApp> createState() => _ThemeAppState();
}

class _ThemeAppState extends State<ThemeApp> {
  // The state that controls the theme
  bool _isDarkMode = false;

  // Function to update the state
  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme Switcher Demo',
      
      // Correctly set the ThemeMode enum based on state
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      
      // Define the actual light theme data
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      
      // Define the actual dark theme data
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
      ),
      
      // Home is a separate widget, passing down the state and toggle function
      home: HomePage(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

// 2. Child Widget (Stateless) to display the UI and the Switch
class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onToggleTheme; // Type for a function that takes a bool

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    // Get the current theme color for text
    Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Switcher'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Current Mode: ${isDarkMode ? 'Dark' : 'Light'}',
              style: TextStyle(fontSize: 24, color: textColor),
            ),
            const SizedBox(height: 20),
            
            // The actual switch widget
            Switch(
              value: isDarkMode,
              onChanged: onToggleTheme, // Use the callback function
            ),
          ],
        ),
      ),
    );
  }
}