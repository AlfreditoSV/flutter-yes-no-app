import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/chat/screens/chat_screen.dart';


void main() {
  runApp(
     ProviderScope(
       child:MainApp()
     ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:AppTheme(colorNumber: 2).theme(),
      home: ChatScreen(),
    );
  }
}
