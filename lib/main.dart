import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/todo_cubit.dart';
import 'blocs/contact_cubit.dart';
import 'pages/todo_home_page.dart';
import 'pages/contact_page.dart';

void main() => runApp(const AdvancedTodoApp());

class AdvancedTodoApp extends StatelessWidget {
  const AdvancedTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TodoCubit()),
        BlocProvider(create: (_) => ContactCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Advanced Flutter BLoC To-Do',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blueAccent,
        ),
        home: const MainMenu(),
      ),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Utama')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('To-Do List'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TodoHomePage()),
              ),
            ),
            ElevatedButton(
              child: const Text('Kontak'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
