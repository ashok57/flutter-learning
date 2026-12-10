import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Changer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ColorChangerPage(),
    );
  }
}

class ColorChangerPage extends StatefulWidget {
  const ColorChangerPage({Key? key}) : super(key: key);

  @override
  State<ColorChangerPage> createState() => _ColorChangerPageState();
}

class _ColorChangerPageState extends State<ColorChangerPage> {
  Color backgroundColor = Colors.white;
  final Random random = Random();

  // Button position and size
  double x = 100;
  double y = 300;
  static const double buttonWidth = 160;
  static const double buttonHeight = 50;

  void changeColor() {
    setState(() {
      backgroundColor = Color.fromRGBO(
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
        1,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      // LayoutBuilder tells us how big the screen area is
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxX = constraints.maxWidth - buttonWidth;
          final maxY = constraints.maxHeight - buttonHeight;

          return Stack(
            children: [
              Positioned(
                left: x,
                top: y,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      // Move by the finger's change, but keep inside the screen
                      x = (x + details.delta.dx).clamp(0.0, maxX);
                      y = (y + details.delta.dy).clamp(0.0, maxY);
                    });
                  },
                  child: ElevatedButton(
                    onPressed: changeColor,
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(buttonWidth, buttonHeight),
                    ),
                    child: const Text('Change Color'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}