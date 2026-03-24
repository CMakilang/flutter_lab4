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
      home: const InfoPage(),
    );
  }
}

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  String appTitle = "Student Information";
  String name = "Charlene Makilang";
  String course = "BS in Programming";
  int year = 3;
  bool _showData = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Basic Information App")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(appTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage('https://lh3.googleusercontent.com/a/ACg8ocLrfLzT-JsACPkebchFB0A_LYIGIFZoFr5klETJ-Ix_7504jUTb=s288-c-no'),
                ),
                const SizedBox(height: 12),
                if (_showData) ...[
                 Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("Name: $name", style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text("Course: $course", style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text("Year: $year", style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
              ] ),
              ], 
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _showData = !_showData;
                    });
                  },
                  child: Text(_showData ? 'Hide Info' : 'Show Info'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
