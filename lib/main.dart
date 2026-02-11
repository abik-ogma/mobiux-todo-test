import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobiux_todo_app/todo/models/todo.dart';
import 'package:mobiux_todo_app/todo/providers/todo_provider.dart';
import 'package:mobiux_todo_app/todo/ui/widgets/todo_card.dart';
import 'package:mobiux_todo_app/todo/ui/widgets/todo_filter_tabs.dart';

void main() {
  runApp(const ProviderScope(child: TodoApp()));
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobiux Todo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedTabIndex = 0;
  int? _updatingTodoId;

  Future<void> _handleToggleComplete(Todo todo) async {
    setState(() => _updatingTodoId = todo.id);

    try {
      await ref.read(todoListProvider.notifier).toggleComplete(todo);

      if (!mounted) return;

      final action = todo.completed ? 'marked as upcoming' : 'completed';
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('"${todo.title}" $action'),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            action: SnackBarAction(
              label: 'VIEW',
              onPressed: () {
                setState(() {
                  _selectedTabIndex = todo.completed ? 0 : 1;
                });
              },
            ),
          ),
        );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Failed to update: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) setState(() => _updatingTodoId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final todoListAsync = ref.watch(todoListProvider);

    final allTodos = todoListAsync.asData?.value ?? [];
    final upcomingTodos = allTodos.where((t) => !t.completed).toList();
    final completedTodos = allTodos.where((t) => t.completed).toList();
    final displayedTodos = _selectedTabIndex == 0
        ? upcomingTodos
        : completedTodos;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello Jack,',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'You have work today',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
        centerTitle: false,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
            ),
            child: TodoFilterTabs(
              selectedIndex: _selectedTabIndex,
              onTabChanged: (index) =>
                  setState(() => _selectedTabIndex = index),
            ),
          ),
          Expanded(child: _buildBody(todoListAsync, displayedTodos)),
        ],
      ),
    );
  }

  Widget _buildBody(AsyncValue<List<Todo>> asyncValue, List<Todo> displayed) {
    if (asyncValue is AsyncLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (asyncValue is AsyncError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: Colors.red[300]),
            const SizedBox(height: 16),
            Text(
              'Failed to load todos',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => ref.invalidate(todoListProvider),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (displayed.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _selectedTabIndex == 0
                  ? Icons.check_circle_outline
                  : Icons.hourglass_empty,
              size: 48,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              _selectedTabIndex == 0
                  ? 'No upcoming tasks!'
                  : 'No completed tasks yet',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.refresh(todoListProvider.future),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: displayed.length,
        itemBuilder: (context, index) {
          final todo = displayed[index];
          return TodoCard(
            todo: todo,
            isUpdating: _updatingTodoId == todo.id,
            onToggleComplete: () => _handleToggleComplete(todo),
          );
        },
      ),
    );
  }
}
