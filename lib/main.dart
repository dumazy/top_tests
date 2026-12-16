import 'package:flutter/material.dart';

import 'calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const _calculator = Calculator();

  int _counter = 0;

  void _updateCounter(int value) {
    setState(() {
      _counter = value;
    });
  }

  void _incrementCounter() => _updateCounter(_calculator.add(_counter, 1));

  void _decrementCounter() => _updateCounter(_calculator.subtract(_counter, 1));

  void _doubleCounter() => _updateCounter(_calculator.multiply(_counter, 2));

  void _halveCounter() => _updateCounter(_calculator.divide(_counter, 2));

  void _negateCounter() => _updateCounter(_calculator.negate(_counter));

  void _resetCounter() => _updateCounter(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('Current value:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: .center,
              children: [
                OutlinedButton(
                  onPressed: _decrementCounter,
                  child: const Text('−1'),
                ),
                OutlinedButton(
                  onPressed: _doubleCounter,
                  child: const Text('×2'),
                ),
                OutlinedButton(
                  onPressed: _halveCounter,
                  child: const Text('÷2'),
                ),
                OutlinedButton(
                  onPressed: _negateCounter,
                  child: const Text('±'),
                ),
                OutlinedButton(
                  onPressed: _resetCounter,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
