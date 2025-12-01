import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/counter_provider_page.dart';
import 'models/counter_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CounterProvider>(
      create: (_) => CounterProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Provider Demo',
        theme: ThemeData(useMaterial3: true),
        home: const CounterProviderPage(),
      ),
    );
  }
}
