import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/gamificationpage.dart';
import 'package:flutter_application_1/pages/journal.dart';
import 'package:flutter_application_1/pages/ai_assistant.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final _controller = TextEditingController();
  int _selectedIndex = 0;
  bool _isDeleteMode = false;
  Set<int> _selectedHabitsForDeletion = {};
  String _selectedFilter = "All"; // Track selected category filter

  // Your habits list, all unchecked initially
  List<_Habit> _habits = [
    _Habit(title: "Morning meditation", category: "Mind", days: 7, completed: false),
    _Habit(title: "Drink water", category: "Health", days: 21, completed: false),
    _Habit(title: "10,000 steps", category: "Fitness", days: 3, completed: false),
    _Habit(title: "Reading", category: "Learning", days: 12, completed: false),
    _Habit(title: "Evening reflection", category: "Mind", days: 5, completed: false),
    _Habit(title: "Stretching", category: "Fitness", days: 0, completed: false),
  ];

  void saveNewTask() {}
  
  // Get filtered habits with their original indices
  List<MapEntry<int, _Habit>> get _filteredHabitsWithIndices {
    if (_selectedFilter == "All") {
      return _habits.asMap().entries.toList();
    }
    return _habits
        .asMap()
        .entries
        .where((entry) => entry.value.category == _selectedFilter)
        .toList();
  }
  
  // Get filtered habits list (for completion percentage calculation)
  List<_Habit> get _filteredHabits {
    return _filteredHabitsWithIndices.map((entry) => entry.value).toList();
  }

  // Changed _pages from fixed list to getter for rebuilding on setState
  List<Widget> get _pages => [
        _buildMainDashboard(),
        AiAssistant(),
        JournalPage(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        ),
        GamificationPage(),
      ];

  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _hoverableCard(Widget child) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: () {},
        hoverColor: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(right: 12),
          child: child,
        ),
      ),
    );
  }

  Widget _buildMainDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting & Progress
          Text.rich(
            TextSpan(
              text: 'Hi Sarah, ',
              style: const TextStyle(fontSize: 24, color: Colors.black),
              children: [
                TextSpan(
                  text: "you're 7 days into greatness ✨",
                  style: TextStyle(color: Colors.teal.shade700),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Keep going strong with your habits!',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Horizontally scrollable cards (fix overflow)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _hoverableCard(_buildCard(
                  title: "AI Insights",
                  content:
                      "Your morning meditation habit is showing great consistency. Consider adding an evening session for better sleep quality.",
                  footer: "See more insights",
                  icon: Icons.insights,
                )),
                _hoverableCard(_buildCard(
                  title: "Streak & XP",
                  content: "Current Streak\n12 days\n\nTotal XP\n750 XP",
                  footer: "230 XP until next level",
                  icon: Icons.local_fire_department,
                )),
                _hoverableCard(_buildWeeklyProgress()),
              ],
            ),
          ),

          const SizedBox(height: 32),
          _buildHabitsSection(),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String content,
    required String footer,
    required IconData icon,
  }) {
    return Container(
      width: 280, // fixed width for consistent horizontal scroll
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.teal, size: 24),
          const SizedBox(height: 12),
          Text(title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 12),
          Text(footer, style: const TextStyle(fontSize: 12, color: Colors.teal)),
        ],
      ),
    );
  }

  Widget _buildWeeklyProgress() {
    final List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final int completedDays = 5;

    return Container(
      width: 280, // fixed width to match cards
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.bar_chart, color: Colors.teal),
          const SizedBox(height: 12),
          const Text("Weekly Progress",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: completedDays / 7,
            color: Colors.teal,
            backgroundColor: Colors.grey[300],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.map((d) {
              final index = days.indexOf(d);
              return CircleAvatar(
                radius: 10,
                backgroundColor:
                    index < completedDays ? Colors.teal : Colors.grey[400],
                child: Text(
                  d,
                  style: const TextStyle(fontSize: 10, color: Colors.white),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitsSection() {
    final filteredHabits = _filteredHabits;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Today's Habits",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Spacer(),
            Text("${_calculateCompletionPercentage()}% Complete",
                style: const TextStyle(color: Colors.teal, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            _buildFilterChip("All"),
            _buildFilterChip("Mind"),
            _buildFilterChip("Fitness"),
            _buildFilterChip("Learning"),
            _buildFilterChip("Health"),
          ],
        ),
        const SizedBox(height: 12),
        // Show filtered habits as tiles
        if (filteredHabits.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Text(
                "No habits found in ${_selectedFilter == 'All' ? 'this category' : _selectedFilter} category",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
            ),
          )
        else
          ..._filteredHabitsWithIndices
              .map((entry) => _buildHabitTile(entry.key, entry.value))
              .toList(),
        const SizedBox(height: 12),
        // Action buttons row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton.icon(
              onPressed: _showAddHabitDialog,
              icon: const Icon(Icons.add, color: Colors.teal),
              label: const Text(
                "Add New Habit",
                style: TextStyle(color: Colors.teal),
              ),
            ),
            const SizedBox(width: 16),
            TextButton.icon(
              onPressed: _toggleDeleteMode,
              icon: Icon(
                _isDeleteMode ? Icons.cancel : Icons.delete,
                color: _isDeleteMode ? Colors.red : Colors.teal,
              ),
              label: Text(
                _isDeleteMode ? "Cancel Delete" : "Delete Habit",
                style: TextStyle(
                  color: _isDeleteMode ? Colors.red : Colors.teal,
                ),
              ),
            ),
          ],
        ),
        // Show delete button when in delete mode and habits are selected
        if (_isDeleteMode && _selectedHabitsForDeletion.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: _deleteSelectedHabits,
                icon: const Icon(Icons.delete_forever, color: Colors.white),
                label: Text(
                  "Delete Selected (${_selectedHabitsForDeletion.length})",
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  int _calculateCompletionPercentage() {
    final filteredHabits = _filteredHabits;
    if (filteredHabits.isEmpty) return 0;
    int completedCount = filteredHabits.where((h) => h.completed).length;
    return ((completedCount / filteredHabits.length) * 100).round();
  }
  
  Widget _buildFilterChip(String category) {
    final isSelected = _selectedFilter == category;
    return FilterChip(
      label: Text(category),
      selected: isSelected,
      onSelected: (bool selected) {
        if (selected) {
          setState(() {
            _selectedFilter = category;
            // Clear selections when changing filter in delete mode
            if (_isDeleteMode) {
              _selectedHabitsForDeletion.clear();
            }
          });
        }
      },
      selectedColor: Colors.teal.shade100,
      checkmarkColor: Colors.teal,
      labelStyle: TextStyle(
        color: isSelected ? Colors.teal.shade900 : Colors.black87,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? Colors.teal : Colors.grey.shade300,
        width: isSelected ? 2 : 1,
      ),
    );
  }

  Widget _buildHabitTile(int index, _Habit habit) {
    final isSelected = _selectedHabitsForDeletion.contains(index);
    final isDeleteMode = _isDeleteMode;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected && isDeleteMode
            ? Colors.red.shade50
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected && isDeleteMode
              ? Colors.red
              : habit.completed
                  ? Colors.teal
                  : Colors.grey.shade300,
          width: isSelected && isDeleteMode ? 2 : 1,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1))
        ],
      ),
      child: Row(
        children: [
          // Show selection checkbox in delete mode, otherwise show completion checkbox
          if (isDeleteMode)
            Checkbox(
              value: isSelected,
              activeColor: Colors.red,
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _selectedHabitsForDeletion.add(index);
                  } else {
                    _selectedHabitsForDeletion.remove(index);
                  }
                });
              },
            )
          else
            Checkbox(
              value: habit.completed,
              activeColor: Colors.teal,
              onChanged: (bool? value) {
                setState(() {
                  _habits[index] = _Habit(
                    title: habit.title,
                    category: habit.category,
                    days: value == true ? habit.days + 1 : 0,
                    completed: value ?? false,
                  );
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "${habit.title} marked as ${value == true ? 'completed' : 'incomplete'}",
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: '${habit.title}\n',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSelected && isDeleteMode
                      ? Colors.red.shade900
                      : Colors.black,
                ),
                children: [
                  TextSpan(
                    text: '${habit.category} • ${habit.days} days',
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected && isDeleteMode
                          ? Colors.red.shade700
                          : Colors.grey,
                    ),
                  )
                ],
              ),
            ),
          ),
          if (habit.completed && !isDeleteMode)
            const Icon(Icons.local_fire_department, color: Colors.orange),
          if (isSelected && isDeleteMode)
            const Icon(Icons.check_circle, color: Colors.red),
        ],
      ),
    );
  }

  void _toggleDeleteMode() {
    setState(() {
      _isDeleteMode = !_isDeleteMode;
      if (!_isDeleteMode) {
        // Clear selections when exiting delete mode
        _selectedHabitsForDeletion.clear();
      }
    });
  }

  void _deleteSelectedHabits() {
    if (_selectedHabitsForDeletion.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No habits selected for deletion"),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Habits"),
          content: Text(
            "Are you sure you want to delete ${_selectedHabitsForDeletion.length} habit(s)? This action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // Sort indices in descending order to avoid index shifting issues
                  final sortedIndices = _selectedHabitsForDeletion.toList()
                    ..sort((a, b) => b.compareTo(a));
                  
                  // Remove habits from highest index to lowest
                  for (final index in sortedIndices) {
                    if (index >= 0 && index < _habits.length) {
                      _habits.removeAt(index);
                    }
                  }
                  
                  // Clear selections and exit delete mode
                  _selectedHabitsForDeletion.clear();
                  _isDeleteMode = false;
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Habits deleted successfully"),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAddHabitDialog() {
    final TextEditingController habitTitleController = TextEditingController();
    final TextEditingController daysController = TextEditingController(text: "0");
    String selectedCategory = "Mind";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Habit"),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: habitTitleController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: "Habit Title",
                        hintText: "Enter habit name",
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: selectedCategory,
                      items: const [
                        DropdownMenuItem(value: "Mind", child: Text("Mind")),
                        DropdownMenuItem(value: "Fitness", child: Text("Fitness")),
                        DropdownMenuItem(value: "Learning", child: Text("Learning")),
                        DropdownMenuItem(value: "Health", child: Text("Health")),
                        DropdownMenuItem(value: "Other", child: Text("Other")),
                      ],
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedCategory = value!;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: "Category",
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: daysController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Number of Days",
                        hintText: "Enter number of days",
                        helperText: "How many days have you maintained this habit?",
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final newTitle = habitTitleController.text.trim();
                if (newTitle.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Habit title can't be empty!")),
                  );
                  return;
                }
                
                // Parse and validate number of days
                final daysText = daysController.text.trim();
                int days = 0;
                if (daysText.isNotEmpty) {
                  final parsedDays = int.tryParse(daysText);
                  if (parsedDays == null || parsedDays < 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter a valid number of days (0 or greater)"),
                      ),
                    );
                    return;
                  }
                  days = parsedDays;
                }
                
                setState(() {
                  _habits.add(_Habit(
                    title: newTitle,
                    category: selectedCategory,
                    days: days,
                    completed: false,
                  ));
                });
                Navigator.of(context).pop();
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  String _getAppBarTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Home';
      case 1:
        return 'AI Assistant';
      case 2:
        return 'Journal';
      case 3:
        return 'Gamification';
      default:
        return 'Home';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getAppBarTitle()),
        backgroundColor: Colors.teal,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.teal,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: NetworkImage(
                        'https://randomuser.me/api/portraits/women/44.jpg'),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Sarah Johnson',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    'sarah.johnson@email.com',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.account_circle),
              title: const Text('Profile'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.teal,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'AI Assistant'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Journal'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Gamification'),
        ],
      ),
    );
  }
}

// Helper Habit class to store habit data
class _Habit {
  final String title;
  final String category;
  final int days;
  final bool completed;

  _Habit({
    required this.title,
    required this.category,
    required this.days,
    required this.completed,
  });
}
