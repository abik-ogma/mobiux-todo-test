import 'package:mobiux_todo_app/todo/services/todo_api.dart';
import 'package:riverpod/riverpod.dart';

final todoApiProvider = Provider((ref) => TodoApi());

final todoListProvider = FutureProvider((ref) async {
  final api = ref.watch(todoApiProvider);
  return await api.getTodoList();
});
