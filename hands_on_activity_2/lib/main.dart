import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

//1st Class
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyCalculator(), // This points to next class
    );
  }
}

//2nd Class
class MyCalculator extends StatefulWidget {
  const MyCalculator({super.key});
  @override
  State<MyCalculator> createState() => _MyCalculatorState();
}

//3rd Class
class _MyCalculatorState extends State<MyCalculator> {

  //Variables For The Inputs
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();
  final controller4 = TextEditingController();

  //Variable For The Result
  String result = "0";

  //Sum The Input
  void calculateSum() {
    setState(() {
      double num1 = double.tryParse(controller1.text) ?? 0;
      double num2 = double.tryParse(controller2.text) ?? 0;
      double num3 = double.tryParse(controller3.text) ?? 0;
      double num4 = double.tryParse(controller4.text) ?? 0;

      result = (num1 + num2 + num3 + num4).toString();
    });
  }

  //Calculator UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),

      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            //Textbox For Number Input
            TextField(
              controller: controller1,
              decoration: const InputDecoration(hintText: "1st Number"),
            ),
            TextField(
              controller: controller2,
              decoration: const InputDecoration(hintText: "2nd Number"),
            ),
            TextField(
              controller: controller3,
              decoration: const InputDecoration(hintText: "3rd Number"),
            ),
            TextField(
              controller: controller4,
              decoration: const InputDecoration(hintText: "4th Number"),
            ),

            //Add Button
            ElevatedButton(
              onPressed: calculateSum, // Link the button to your function
              child: const Text("Add"),
            ),

            //Show Result
            Text("Result: $result", style: const TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
