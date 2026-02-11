import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobiux_todo_app/todo/providers/todo_provider.dart';
import 'package:mobiux_todo_app/todo/ui/widgets/home_screen_tabbar.dart';
import 'package:mobiux_todo_app/todo/ui/widgets/todo_list_item.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  int selectedTabIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final todoListAsyncValue = ref.watch(todoListProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello Jack,",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "You have work today",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.notifications_none),
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_rounded)),
            ],
          ),
        ],
        centerTitle: false,
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: HomeScreenTabbarWidget(
              onTabChanged: (index) => _onTabSelected(index),
            ),
          ),
          Expanded(
            child: todoListAsyncValue.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
              data: (todos) {
                final filteredTodos = todos.where((todo) {
                  return selectedTabIndex == 0
                      ? !todo.completed
                      : todo.completed;
                }).toList();
                if (filteredTodos.isEmpty) {
                  return Center(child: Text('No todos found'));
                }
                return ListView.builder(
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TodoListItemWidget(todo: filteredTodos[index]),
                  ),
                  itemCount: filteredTodos.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class IconAndTextWidget extends StatelessWidget {
  const IconAndTextWidget({super.key, required this.text, required this.icon});
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        Text(text, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
