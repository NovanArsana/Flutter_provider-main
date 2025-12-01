import 'package:flutter/material.dart';

class CounterPageSetState extends StatefulWidget {
  @override
  _CounterPageSetStateState createState() => _CounterPageSetStateState();
}

class _CounterPageSetStateState extends State<CounterPageSetState> {
  int counter = 0;

  void increment() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter (setState)")),
      body: Center(
        child: Text(
          "$counter",
          style: TextStyle(fontSize: 40),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
