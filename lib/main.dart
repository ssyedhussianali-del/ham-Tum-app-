import 'package:flutter/material.dart';

void main() {
  runApp(HamTumApp());
}

class HamTumApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ham Tum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: LoveCalculator(),
    );
  }
}

class LoveCalculator extends StatefulWidget {
  @override
  _LoveCalculatorState createState() => _LoveCalculatorState();
}

class _LoveCalculatorState extends State<LoveCalculator> {
  final name1Controller = TextEditingController();
  final name2Controller = TextEditingController();
  String result = '';

  void calculateLove() {
    String name1 = name1Controller.text.trim();
    String name2 = name2Controller.text.trim();
    if (name1.isEmpty || name2.isEmpty) {
      setState(() {
        result = 'Dono naam daalo pehle 😅';
      });
      return;
    }
    int sum = (name1 + name2).codeUnits.reduce((a, b) => a + b);
    int percent = (sum % 51) + 50;
    setState(() {
      result = '$name1 ❤️ $name2 = $percent%';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(title: Text('Ham Tum ❤️'), backgroundColor: Colors.pink),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Love Calculator', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            TextField(controller: name1Controller, decoration: InputDecoration(labelText: 'Pehla Naam', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person))),
            SizedBox(height: 15),
            TextField(controller: name2Controller, decoration: InputDecoration(labelText: 'Dusra Naam', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person_outline))),
            SizedBox(height: 25),
            ElevatedButton(onPressed: calculateLove, style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)), child: Text('Calculate ❤️', style: TextStyle(fontSize: 18))),
            SizedBox(height: 30),
            Text(result, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.pink[700]), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}