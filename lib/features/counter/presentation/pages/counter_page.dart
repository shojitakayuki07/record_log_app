import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record_log_app/features/counter/presentation/providers/counter_providers.dart';
import 'package:record_log_app/features/counter/presentation/widgets/counter_display.dart';

/// Counter page (View in MVVM)
///
/// This is the View in the MVVM pattern. It observes the ViewModel (CounterViewModel)
/// and rebuilds when the state changes. It delegates all business logic to the ViewModel.
class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Flutter Clean Architecture'),
      ),
      body: Center(
        child: counterState.when(
          data: (counter) => CounterDisplay(value: counter.value),
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Error: ${error.toString()}',
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(counterViewModelProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: counterState.isLoading
            ? null
            : () {
                ref.read(counterViewModelProvider.notifier).increment();
              },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}