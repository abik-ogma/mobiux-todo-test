// https://06c3-2401-4900-883c-35bd-5d81-34d9-9378-4773.ngrok-free.app
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobiux_todo_app/todo/models/todo.dart';

class TodoApi {
  // Get Todo List
  Future<List<Todo>> getTodoList() async {
    final response = await http.get(
      Uri.parse(
        'https://06c3-2401-4900-883c-35bd-5d81-34d9-9378-4773.ngrok-free.app/todos',
      ),
    );
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Todo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load todo list');
    }
  }

  // Update Todo
}
