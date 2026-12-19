import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/spacing.dart';
import 'todo_notifier.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(todoByIdProvider(id));
    final tt = Theme.of(context).textTheme;

    if (todo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('To-do not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              todo.title,
              style: tt.headlineSmall?.copyWith(
                decoration:
                    todo.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              todo.description.isEmpty
                  ? 'No description provided.'
                  : todo.description,
              style: tt.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.l),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Completed'),
              value: todo.isCompleted,
              onChanged: (_) =>
                  ref.read(todoListProvider.notifier).toggle(todo.id),
            ),
          ],
        ),
      ),
    );
  }
}