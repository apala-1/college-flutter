import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateProvider<int>((ref) => 0);
class ExpensiveWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Add your expensive widget logic here, e.g., a complex layout or computation
    return Text('This is an expensive widget');
  }
}

void main() {
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterScreen(),
    );
  }
}

class CounterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter App')),
      body: Center(
        child: Consumer(
  child: ExpensiveWidget(), // This won't rebuild!
  builder: (context, ref, child) {
    final count = ref.watch(counterProvider);
    
    return Column(
      children: [
        Text('Count: $count'), // Rebuilds on change
        child!, // Doesn't rebuild (reused)
      ],
    );
  },
)
      ),
      floatingActionButton: Consumer(
        builder: (context, ref, child) {
          return FloatingActionButton(
            onPressed: () {
              ref.read(counterProvider.notifier).state++;
            },
            child: Icon(Icons.add),
          );
        },
      ),
    );
  }
}
