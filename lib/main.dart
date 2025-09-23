import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/gamificationpage.dart';
import 'package:flutter_application_1/pages/homepage.dart';
import 'package:flutter_application_1/pages/ai_assistant.dart';
import 'package:flutter_application_1/pages/first_page.dart';
import 'package:flutter_application_1/pages/journal.dart';
import 'package:flutter_application_1/pages/settings_page.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  final _controller=TextEditingController();
  MyApp({super.key});
  void saveNewTask(){
    
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:FirstPage(),
      routes: {
        '/firstpage': (context)=>FirstPage(),
        '/homepage': (context)=>HomePage(),
        '/settingspage':(context)=>SettingsPage(),
        '/aiassistantpage': (context)=>AiAssistant(),
        '/journalpage': (context)=>JournalPage(
          controller:_controller,
          onSave: saveNewTask,
          onCancel:()=>Navigator.of(context).pop(),
        ),
        '/gamificationpage': (context)=>GamificationPage(),
      }
      );
  }
}