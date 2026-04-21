import 'package:finals/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://pucstmweugiporptphul.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB1Y3N0bXdldWdpcG9ycHRwaHVsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NzYxMjksImV4cCI6MjA4NzQ1MjEyOX0.GFdN8GFLxM9sfQSgWYxLy_Fh1WSqGVKbM6UKilF8tfQ',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ChatPage(username: 'Timothy'),
    );
  }
}
