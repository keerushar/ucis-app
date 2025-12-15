import 'package:flutter/material.dart';
import 'package:ucis_app/civic_test_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> modules = [
      'Practice Mode Setup',
      'Reading Module',
      'Writing Module',
      'Speaking Module',
      'Civic Module',
      'User Insight & Progress Tracking',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('USCIS Study Tool')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Quick Tests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CivicTestPage())),
            child: const Text('Civic MCQ Test (5 questions)'),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Listening Test'),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Reading Test'),
          ),
          const SizedBox(height: 30),
          const Text('Modules', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...modules.map((m) => Card(
                color: Colors.grey.shade900,
                child: ListTile(
                  title: Text(m),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                ),
              )),
        ],
      ),
    );
  }
}