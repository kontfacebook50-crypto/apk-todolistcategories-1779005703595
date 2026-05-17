import 'package:flutter/material.dart';

void main() => runApp(const TodoListCategoriesApp());

class TodoListCategoriesApp extends StatelessWidget {
  const TodoListCategoriesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TodoListCategories',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomePage(),
    );
  }
}

class TodoItem {
  String title;
  bool isDone;
  TodoItem({required this.title, this.isDone = false});
}

class Category {
  String name;
  List<TodoItem> items;
  Category({required this.name, required this.items});
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) :