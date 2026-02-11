import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobiux_todo_app/todo/models/todo.dart';

class TodoApi {
  static const _baseUrl =
      'https://06c3-2401-4900-883c-35bd-5d81-34d9-9378-4773.ngrok-free.app';

  Future<List<Todo>> getTodoList() async {
    final response = await http.get(Uri.parse('$_baseUrl/todos'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Todo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load todos');
    }
  }

  Future<Todo> updateTodo(int id, {required bool completed}) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/todos/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'completed': completed}),
    );
    if (response.statusCode == 200) {
      return Todo.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Failed to update todo: ${response.statusCode} ${response.body}',
      );
    }
  }
}
