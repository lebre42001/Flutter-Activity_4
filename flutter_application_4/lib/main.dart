import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // B. Dart Variables (required)
    String appTitle = 'Basic Information App';
    String studentName = 'Your Name Here';
    String program = 'BS Information Technology';
    int yearLevel = 2;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(
          title: Text(appTitle),
          centerTitle: true,
        ),
        body: Center(
          // Centers the whole content area horizontally
          child: Column(
            // D. Centered vertically
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Using Container + Padding (clean card style)
              Container(
                width: 320,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Student Information',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12), // spacing

                    // Row widget (label + value)
                    Row(
                      children: [
                        const Text(
                          'Name: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        Expanded(
                          child: Text(
                            studentName,
                            style: const TextStyle(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Text(
                          'Program: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        Expanded(
                          child: Text(
                            program,
                            style: const TextStyle(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Text(
                          'Year Level: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          yearLevel.toString(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Extra neat footer text (still centered vertically overall)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Flutter Widgets Used: Column, Row, Text, Container, Center, SizedBox, Padding',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
