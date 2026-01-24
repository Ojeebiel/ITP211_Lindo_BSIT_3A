import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget buildCell(IconData title, Color borderColor) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Center(
        child: Icon(
          title,
          size: 100,
          color: Colors.yellow,
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("Owen Gilbert B. Lindo"),
        ),
        body: Padding(
          padding: EdgeInsets.all(50),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
                width: 1,
              ),
            ),
            child: Column(
              children:  [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                    ],
                  )
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),

                    ],)
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                    ],
                  )
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                    ],
                  )
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                      Expanded(child: buildCell(Icons.star, Colors.black)),
                    ],
                  )
                ),
              ],
            ),
          ),
          
          
          
        )
      ),
    );
  }
}
