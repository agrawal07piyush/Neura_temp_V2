import 'package:flutter/material.dart';
import 'package:flutter_application_1/util/my_button.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class JournalPage extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const JournalPage({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  String? selectedMood;
  late stt.SpeechToText _speech;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  Future<void> _startListening() async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          setState(() {
            widget.controller.text = result.recognizedWords;
          });
        },
      );
    }
  }

  void _stopListening() {
    setState(() => _isListening = false);
    _speech.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Journal Entry'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "How are you feeling today?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),

            // Mood options with hover effect
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _moodOption("Great", Icons.sentiment_very_satisfied, Colors.green),
                _moodOption("Good", Icons.sentiment_neutral, Colors.amber),
                _moodOption("Not Good", Icons.sentiment_dissatisfied, Colors.red),
              ],
            ),

            const SizedBox(height: 40),

            // Text Input Area with card style
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: widget.controller,
                maxLines: 6,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Write about your day...",
                  hintStyle: TextStyle(color: Colors.grey[400]),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Buttons row with hover effect
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _hoverableButton(
                  child: MyButton(text: "SAVE", onPressed: widget.onSave),
                ),
                const SizedBox(width: 24),
                _hoverableButton(
                  child: MyButton(text: "CANCEL", onPressed: widget.onCancel),
                ),
              ],
            ),
          ],
        ),
      ),

      // Floating mic button with color toggle
      floatingActionButton: FloatingActionButton(
        backgroundColor: _isListening ? Colors.red : Colors.teal,
        onPressed: _isListening ? _stopListening : _startListening,
        child: Icon(
          _isListening ? Icons.stop : Icons.mic,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _hoverableButton({required Widget child}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {},
        child: child,
      ),
    );
  }

  Widget _moodOption(String mood, IconData icon, Color color) {
    final bool isSelected = selectedMood == mood;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMood = mood;
        });
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor:
                  isSelected ? color.withOpacity(0.2) : Colors.grey[300],
              child: Icon(icon, size: 36, color: color),
            ),
            const SizedBox(height: 8),
            Text(
              mood,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
