import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_item.dart';
import 'add_todo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.watch<TodoProvider>();
    final todos = todoProvider.todos;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Todo List"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: "Clear completed",
            onPressed: () {
              todoProvider.clearCompleted();
            },
          ),
        ],
      ),
      body: todos.isEmpty
          ? const Center(child: Text("No todos yet. Add one!"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (ctx, i) => TodoItem(todo: todos[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTodoScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
