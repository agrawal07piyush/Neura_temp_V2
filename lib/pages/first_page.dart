import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/gamificationpage.dart';
import 'package:flutter_application_1/pages/ai_assistant.dart';
import 'package:flutter_application_1/pages/journal.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final _controller = TextEditingController();
  int _selectedIndex = 0;

  late final List<Widget> _pages;
  void saveNewTask(){
    
  }
  @override
  void initState() {
    super.initState();
    _pages = [
      AiAssistant(),
      JournalPage(controller: _controller,onSave: saveNewTask,
          onCancel:()=>Navigator.of(context).pop(),),
      GamificationPage(),
    ];
  }

  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Neural Habit"),
        titleTextStyle: const TextStyle(color: Colors.white),
        backgroundColor: Colors.black,
      ),
      body: _pages[_selectedIndex],
      drawer: Drawer(
        backgroundColor: Colors.deepPurple,
        child: Column(
          children: [
            const DrawerHeader(
              child: Icon(Icons.favorite, size: 48),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("H O M E"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/homepage');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("S E T T I N G S"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settingspage');
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: 'AI Assistant',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ad_units),
            label: 'Journal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.games_rounded),
            label: 'Gamification',
          ),
        ],
      ),
    );
  }
}
