import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
  const ColorChangerPage({super.key});

  @override
  State<ColorChangerPage> createState() => _ColorChangerPageState();
}

class _ColorChangerPageState extends State<ColorChangerPage> {
  Color backgroundColor = Colors.white;
  final Random random = Random();

  void changeColor() {
    setState(() {
      backgroundColor = Color.fromRGBO(
        random.nextInt(256), // red:   0 to 255
        random.nextInt(256), // green: 0 to 255
        random.nextInt(256), // blue:  0 to 255
        1, // opacity: 1 = fully visible
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: ElevatedButton(
          onPressed: changeColor,
          child: const Text('Change Color'),
        ),
      ),
    );
  }
}
