import 'package:todo_domain/todo_domain.dart';

class FakeTodoRepository implements TodoRepository {
  List<Todo> _todos = [];

  @override
  Future<List<Todo>> getTodos() async => List.of(_todos);

  @override
  Future<void> saveTodos(List<Todo> todos) async {
    _todos = List.of(todos);
  }
}