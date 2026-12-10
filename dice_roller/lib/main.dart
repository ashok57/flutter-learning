import 'dart:math';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({Key? key}) : super (key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3D Dice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
      home: const Dice3DPage(),
      );
  }
}

class Dice3DPage extends StatefulWidget {
  const Dice3DPage ({Key ? key}) : super(key: key);

  @override
  State<Dice3DPage> createState() => _Dice3DPageState();
}

class _Dice3DPageState extends State<Dice3DPage>
with SingleTickerProviderStateMixin{
  static const double cubeSize = 140;

  double rotX =  -0.5;
  double rotY =  0.6;

  final Random random = Random();
  late final AnimationController _controller;
  double _startX=0, _startY= 0, _endX = 0, _endY = 0;

  static const List<List<double>> faces = [
    [1,0,0],
    [6,0,pi],
  [3,0,pi/2],
  [4,0,-pi/2],
  [5,-pi/2 , 0],
  [2, pi /2, 0],
  ];

  static const Map<int , List<double>> targets = {
    1: [0,0],
    2: [-pi / 2, 0],
    3: [0, -pi/2],
    4: [0 , pi / 2],
    5: [pi /2, 0],
    6: [0, pi],
  };

static const Map<int, List<int>> dotPositions = {
  1: [4],
  2: [0, 8],
  3: [0, 4, 8],
  4: [0, 2, 6, 8],
  5: [0, 2, 4, 6, 8],
  6: [0, 2, 3, 5, 6, 8],
};

@override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
      )..addListener(() {
        final t = Curves.easeOutCubic.transform(_controller.value);
        setState(() {
          rotX = _startX + (_endX - _startX) * t;         
          rotY = _startY + (_endY - _startY) * t;         
        });
      });
  }

  @override
  void dispose () {
    _controller.dispose();
    super.dispose();
  }

  double _land(double current, double target, int extraTurns) {
    final turns = ((current - target) / (2 * pi)). round();
    return target + 2 * pi * (turns + extraTurns);
  }

  void rollDice () {
    final value = random.nextInt(6) + 1;
    final target = targets[value]!;
    _startX = rotX;
    _startY = rotY;
    _endX = _land(rotX, target[0], 1 + random.nextInt(2));
    _endY = _land(rotY, target[1], 2 + random.nextInt(2));
    _controller.forward(from: 0);
  }

  void resetView() {
    _controller.stop();
    setState(() {
      rotX = -0.5;
      rotY = 0.6;
    });
  }
  @override
  Widget build(BuildContext context) {
    final rot = Matrix4.identity()
    ..rotateX(rotX)
    ..rotateY(rotY);

  final List<Widget> faceWidgets = [];
  int facingValue = 1;
  double bestZ = -2;

  for (final f in faces) {
    final value = f[0].toInt();

    final faceRot = Matrix4.identity()
    ..rotateX(f[1])
    ..rotateY(f[2]);

    final orient = rot.clone()..multiply(faceRot);

    final z= orient.entry(2, 2);
    if(z > bestZ) {
      bestZ = z ;
      facingValue = value;
    }
    if (z <=0) continue;

    final matrix = Matrix4.identity()
    ..setEntry(3, 2, 0.0012)
    ..multiply(orient)
    ..translate(0.0, 0.0, cubeSize / 2);

    final shade = Color.lerp(
      Colors.grey.shade600,
      Colors.white,
      z.clamp(0.0, 1.0),
    )!;

    faceWidgets.add(
      Transform(
        alignment: Alignment.center,
        transform: matrix,
        child: DiceFace(
          value: value,
          size : cubeSize,
          color: shade,
          dots : dotPositions[value]!,
        ),
      ),
    );
  }

  return Scaffold(
    appBar : AppBar(title : const Text('3D Dice'), centerTitle: true),
    body : Column (
      children: [
        Expanded(
          child: GestureDetector(
            onPanStart: (_) => _controller.stop(),
            onPanUpdate: (details) {
              setState(() {
                rotY += details.delta.dx * 0.01;
                rotX -= details.delta.dy * 0.01;
              });
            },
            onTap: rollDice,
            child: Container(
              color: Colors.transparent,
              alignment: Alignment.center,
              child: SizedBox(
                width: cubeSize * 3.0,
                height:  cubeSize * 3.0,
                child: Stack(
                  alignment: Alignment.center,
                  children: faceWidgets,
                ), 
              ),
            ),
          ),
          ),
          Text (
            'Facing you: $facingValue',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Drag to rotate  • Tap to roll'),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: rollDice,
                icon: const Icon(Icons.casino),
                label: const Text('roll'),
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed: resetView,
                  icon : const Icon(Icons.refresh),
                  label: const Text('Reset view'),
                ),
            ],
          ),
          const SizedBox(height: 32),
      ],
      ),
  );
  }
}

class DiceFace extends StatelessWidget {
  final int value;
  final double size;
  final Color color;
  final List<int> dots;

  const DiceFace({
    Key ? key,
    required this.value,
    required this.size,
    required this.color,
    required this.dots,
  }) : super (key: key);

  @override
  Widget build (BuildContext context) {
    return Container (
      width: size,
      height : size,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16), 
        border : Border.all(color: Colors.black54, width : 2),
      ),
      child : GridView.count (
        crossAxisCount : 3,
        padding: EdgeInsets.zero,
        physics :  const NeverScrollableScrollPhysics(),
        children : List.generate(9, (index) {
          return Center (
            child: dots.contains(index)
            ? Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: value ==1 ? Colors.red.shade700 : Colors.black87, shape: BoxShape.circle,
              ),
              )
              : null,
          );
        }),
      ),
      );
  }
}