// ...existing code...
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/counter_provider.dart';

class CounterProviderPage extends StatelessWidget {
  const CounterProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<CounterProvider, int>((p) => p.counter);
    final provider = context.read<CounterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Counter (Provider)")),
      body: Center(
        child: Text(
          "$count",
          style: const TextStyle(fontSize: 40),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "inc",
            onPressed: provider.increment,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            heroTag: "dec",
            onPressed: provider.decrement,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            heroTag: "reset",
            onPressed: provider.reset,
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
// ...existing code...