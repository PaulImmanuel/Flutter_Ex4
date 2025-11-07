import 'package:flutter/material.dart';
// import 'dart:math'; // We don't need 'dart:math' anymore

void main() {
  runApp(const VideoApp()); // Renamed
}

// Renamed from MyApp to VideoApp
class VideoApp extends StatefulWidget {
  const VideoApp({super.key});

  @override
  State<VideoApp> createState() => _VideoApp();
}

// Renamed from _MyApp to _VideoApp
class _VideoApp extends State<VideoApp> {
  final _formkey = GlobalKey<FormState>();

  // Renamed controllers to match our video app
  final _titleController = TextEditingController();
  final _urlController = TextEditingController();
  final _subjectController = TextEditingController();

  String _result = ""; // This will show the "added" video details

  // Renamed from _calculateEmi to _addVideo
  void _addVideo() {
    // This checks if all validators passed
    if (_formkey.currentState!.validate()) {
      
      // 1. Get the values from the controllers
      String title = _titleController.text;
      String url = _urlController.text;
      String subject = _subjectController.text;

      // 2. Update the state to display the result
      setState(() {
        _result =
            "Video Added Successfully!\n\nTitle: $title\nURL: $url\nSubject: $subject";
      });

      // 3. Optional: Clear the fields after adding
      _titleController.clear();
      _urlController.clear();
      _subjectController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Educational Video App", // Changed title
      home: Scaffold(
        backgroundColor:
            const Color.fromARGB(255, 243, 242, 225), // Kept background
        appBar: AppBar(
          title: const Text("Educational Video App"), // Changed title
          backgroundColor: Colors.blue, // Changed color
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                // --- Title Field ---
                TextFormField(
                  controller: _titleController, // Updated
                  keyboardType: TextInputType.text, // Updated
                  decoration: const InputDecoration(
                    labelText: "Video Title", // Updated
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the video title"; // Updated
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                
                // --- URL Field ---
                TextFormField(
                  controller: _urlController, // Updated
                  keyboardType: TextInputType.url, // Updated
                  decoration: const InputDecoration(
                    labelText: "Video URL", // Updated
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the video URL"; // Updated
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // --- Subject Field ---
                TextFormField(
                  controller: _subjectController, // Updated
                  keyboardType: TextInputType.text, // Updated
                  decoration: const InputDecoration(
                    labelText: "Subject (e.g., Math)", // Updated
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the subject"; // Updated
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                
                // --- Button ---
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Changed color
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _addVideo, // Updated function
                  child: const Text("Add Video"), // Updated text
                ),
                const SizedBox(height: 20), // Added more space
                
                // --- Result Display ---
                Text(
                  _result,
                  style: const TextStyle(
                    color: Colors.green, // Kept color
                    fontSize: 18, // Slightly smaller
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}