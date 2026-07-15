import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});
  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      height: 40,
      width: 110,
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                if (counter == 0) {
                  return;
                }
                counter--;
              });
            },
            icon: Icon(Icons.remove_circle_outline),
          ),
          Text("$counter", style: TextStyle(fontSize: 20)),
          IconButton(
            onPressed: () {
              setState(() {
                counter++;
              });
            },
            icon: Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}
