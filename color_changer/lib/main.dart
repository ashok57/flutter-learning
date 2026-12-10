import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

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
  Color backgroundColor = Colors.black;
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

      body: LayoutBuilder(
        builder: (context, Constraints) {
          final maxX = Constraints.maxWidth - buttonWidth;
          final maxY = Constraints.maxHeight - buttonHeight;

          return Stack(
            children: [
              Positioned(
                left: x,
                top: y,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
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
