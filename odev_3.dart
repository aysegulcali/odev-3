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
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purple,
          title: const Text("Column & Row Tasarımı"),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Üst Başlık
              Container(
                height: 60,
                color: Colors.deepPurpleAccent,
                alignment: Alignment.center,
                child: const Text(
                  "Üst Başlık",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              const SizedBox(height: 12),

              // Box 1 - 2 - 3 (Row içinde)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.orange,
                    child: const Text(
                      "Box 1",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.green,
                    child: const Text(
                      "Box 2",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.blue,
                    child: const Text(
                      "Box 3",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Alt Box A
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Text(
                    "Alt Box A",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),

              // Alt Box B
              Expanded(
                child: Container(
                  color: Colors.redAccent,
                  alignment: Alignment.center,
                  child: const Text(
                    "Alt Box B",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
