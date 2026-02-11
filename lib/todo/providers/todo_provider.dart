import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobiux_todo_app/todo/models/todo.dart';
import 'package:mobiux_todo_app/todo/services/todo_api.dart';

final todoApiProvider = Provider((ref) => TodoApi());

final todoListProvider =
    AsyncNotifierProvider<TodoListNotifier, List<Todo>>(TodoListNotifier.new);

class TodoListNotifier extends AsyncNotifier<List<Todo>> {
  @override
  Future<List<Todo>> build() async {
    final api = ref.watch(todoApiProvider);
    return api.getTodoList();
  }

  Future<void> toggleComplete(Todo todo) async {
    final api = ref.read(todoApiProvider);
    final previousState = state;

    // Optimistic update
    state = AsyncData([
      for (final t in state.value ?? [])
        if (t.id == todo.id) t.copyWith(completed: !todo.completed) else t,
    ]);

    try {
      await api.updateTodo(todo.id, completed: !todo.completed);
    } catch (e) {
      // Rollback on failure
      state = previousState;
      rethrow;
    }
  }
}
