import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const TipcalculatorPage(),
    );
  }
}

class TipcalculatorPage extends StatefulWidget {
  const TipcalculatorPage({Key? key}) : super(key: key);

  @override
  State<TipcalculatorPage> createState() => _TipcalculatorPageState();
}

class _TipcalculatorPageState extends State<TipcalculatorPage> {
  final TextEditingController billController = TextEditingController();
  double tipPercent = 20;
  int people = 1;

  @override
  void dispose() {
    billController.dispose();
    super.dispose();
  }

  double get bill => double.tryParse(billController.text) ?? 0;
  double get tipAmount => bill * tipPercent / 100;
  double get total => bill + tipAmount;
  double get perPerson => total / people;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tip Calculator'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: billController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Bill Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 24),

            Text(
              'Tip : ${tipPercent.round()}%',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Slider(
              value: tipPercent,
              min: 0,
              max: 30,
              divisions: 30,
              label: '${tipPercent.round()}%',
              onChanged: (value) => setState(() => tipPercent = value),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                const Text(
                  'Split between',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                IconButton(
                  onPressed: people > 1 ? () => setState(() => people--) : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text('$people', style: const TextStyle(fontSize: 20)),
                IconButton(
                  onPressed: () => setState(() => people++),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow(label: 'Tip amount', value: tipAmount),
                    const Divider(height: 24),
                    ResultRow(label: 'Total', value: total, isBold: true),
                    const Divider(height: 24),
                    ResultRow(label: "Per person", value: perPerson),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;

  const ResultRow({
    Key? key,
    required this.label,
    required this.value,
    this.isBold = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Style = TextStyle(
      fontSize: isBold ? 22 : 18,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Style),
        Text('₹${value.toStringAsFixed(2)}', style: Style),
      ],
    );
  }
}
