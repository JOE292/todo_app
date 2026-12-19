import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_domain/todo_domain.dart';

import '../data/fake_todo_repository.dart';


final todoRepositoryProvider = Provider<TodoRepository>(
  (ref) => FakeTodoRepository(),
);

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    _load();
    return const [];
  }

  Future<void> _load() async {
    state = await ref.read(todoRepositoryProvider).getTodos();
  }

  void add(String title, String description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
    );
    state = [todo, ...state]; // new item goes at the TOP
    _save();
  }

  void toggle(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
    _save();
  }

  Future<void> _save() =>
      ref.read(todoRepositoryProvider).saveTodos(state);
}

final todoListProvider =
    NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);


final todoByIdProvider = Provider.family<Todo?, String>((ref, id) {
  final todos = ref.watch(todoListProvider);
  return todos.where((t) => t.id == id).firstOrNull;
});