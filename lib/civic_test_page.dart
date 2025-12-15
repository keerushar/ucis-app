import 'package:flutter/material.dart';

class CivicTestPage extends StatefulWidget {
  const CivicTestPage({super.key});

  @override
  State<CivicTestPage> createState() => _CivicTestPageState();
}

class _CivicTestPageState extends State<CivicTestPage> {
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'What is the supreme law of the land?',
      'options': [
        'The Constitution',
        'Bill of Rights',
        'The Declaration',
        'The President',
      ],
      'answer': 'The Constitution',
    },
    {
      'question': 'How many amendments does the Constitution have?',
      'options': ['10', '27', '50', '33'],
      'answer': '27',
    },
    {
      'question': 'What are the first three words of the Constitution?',
      'options': [
        'We the People',
        'In the Beginning',
        'For the Union',
        'We the Citizens',
      ],
      'answer': 'We the People',
    },
    {
      'question':
          'What do we call the first ten amendments to the Constitution?',
      'options': ['Bill of Rights', 'Articles', 'Preamble', 'Civil Rights'],
      'answer': 'Bill of Rights',
    },
    {
      'question': 'What is one right or freedom from the First Amendment?',
      'options': ['Speech', 'Voting', 'Travel', 'Bear Arms'],
      'answer': 'Speech',
    },
  ];

  int _currentQuestion = 0;
  String? _selected;
  int _score = 0;

  void _nextQuestion() {
    if (_selected == questions[_currentQuestion]['answer']) {
      _score++;
    }
    if (_currentQuestion < questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selected = null;
      });
    } else {
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: const Text('Test Completed'),
              content: Text('Your score is $_score/${questions.length}'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[_currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text('Civic Test')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${_currentQuestion + 1}/${questions.length}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(q['question'], style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ...q['options'].map(
              (opt) => RadioListTile(
                title: Text(
                  opt,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: opt,
                groupValue: _selected,
                onChanged: (val) => setState(() => _selected = val),
                activeColor: Colors.redAccent,
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
