import 'package:flutter/material.dart';
import 'pages/computer_list_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ComputadorasApp());
}

class ComputadorasApp extends StatelessWidget {
  const ComputadorasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRUD Computadoras',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF5B86E5),
        brightness: Brightness.light,
      ),
      home: const ComputerListPage(),
    );
  }
}
