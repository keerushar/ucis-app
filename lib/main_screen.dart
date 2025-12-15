import 'package:flutter/material.dart';
import 'package:ucis_app/profile_page.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [HomeScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('USCIS Civic Test'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(Icons.flag, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'US Citizenship Test Preparation',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Master the civic test with comprehensive practice',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Practice Modules',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildModuleGrid(context),
            SizedBox(height: 24),
            Text(
              'Quick Tests',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildQuickTestCard(
              context,
              'Civic Knowledge Test',
              'Test your knowledge of US history and civics',
              Icons.quiz,
              Colors.green,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CivicTestScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildModuleCard(
          context,
          'Practice Mode',
          Icons.school,
          Colors.orange,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => PracticeModeScreen()),
          ),
        ),
        _buildModuleCard(
          context,
          'Reading Module',
          Icons.chrome_reader_mode,
          Colors.purple,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ReadingModuleScreen()),
          ),
        ),
        _buildModuleCard(
          context,
          'Writing Module',
          Icons.edit,
          Colors.red,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WritingModuleScreen()),
          ),
        ),
        _buildModuleCard(
          context,
          'Speaking Module',
          Icons.mic,
          Colors.teal,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SpeakingModuleScreen()),
          ),
        ),
      ],
    );
  }

  Widget _buildModuleCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: color),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickTestCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

class CivicTestScreen extends StatefulWidget {
  @override
  _CivicTestScreenState createState() => _CivicTestScreenState();
}

class _CivicTestScreenState extends State<CivicTestScreen> {
  int currentQuestion = 0;
  int score = 0;
  bool hasAnswered = false;
  int? selectedAnswer;
  bool testCompleted = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'What is the supreme law of the land?',
      'options': [
        'The Constitution',
        'The Declaration of Independence',
        'The Bill of Rights',
        'Federal Laws',
      ],
      'correct': 0,
    },
    {
      'question': 'What does the Constitution do?',
      'options': [
        'Protects basic rights of Americans',
        'Sets up the government',
        'Defines the law of the land',
        'All of the above',
      ],
      'correct': 3,
    },
    {
      'question':
          'The idea of self-government is in the first three words of the Constitution. What are these words?',
      'options': [
        'We the People',
        'Life, Liberty, and',
        'United States of',
        'In Order to',
      ],
      'correct': 0,
    },
    {
      'question': 'What is an amendment?',
      'options': [
        'A law',
        'A change to the Constitution',
        'A court decision',
        'A presidential order',
      ],
      'correct': 1,
    },
    {
      'question':
          'What do we call the first ten amendments to the Constitution?',
      'options': [
        'The Articles',
        'The Bill of Rights',
        'The Preamble',
        'The Declaration',
      ],
      'correct': 1,
    },
  ];

  void answerQuestion(int answerIndex) {
    if (hasAnswered) return;

    setState(() {
      selectedAnswer = answerIndex;
      hasAnswered = true;
      if (answerIndex == questions[currentQuestion]['correct']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        hasAnswered = false;
        selectedAnswer = null;
      } else {
        testCompleted = true;
      }
    });
  }

  void restartTest() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      hasAnswered = false;
      selectedAnswer = null;
      testCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (testCompleted) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Test Results'),
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  score >= 4 ? Icons.celebration : Icons.try_sms_star_outlined,
                  size: 80,
                  color: score >= 4 ? Colors.green : Colors.orange,
                ),
                SizedBox(height: 24),
                Text(
                  score >= 4 ? 'Congratulations!' : 'Keep Practicing!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text(
                  'Your Score: $score/${questions.length}',
                  style: TextStyle(fontSize: 24, color: Colors.blue[700]),
                ),
                SizedBox(height: 8),
                Text(
                  '${((score / questions.length) * 100).round()}%',
                  style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                ),
                SizedBox(height: 32),
                Text(
                  score >= 4
                      ? 'You passed! You need at least 6 out of 10 correct answers on the actual test.'
                      : 'You need more practice. Keep studying to improve your score.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 32),
                ElevatedButton(
                  onPressed: restartTest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: Text('Take Test Again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Civic Knowledge Test'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[700]!),
            ),
            SizedBox(height: 16),
            Text(
              'Question ${currentQuestion + 1} of ${questions.length}',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 24),
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  questions[currentQuestion]['question'],
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: questions[currentQuestion]['options'].length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedAnswer == index;
                  bool isCorrect =
                      index == questions[currentQuestion]['correct'];
                  Color cardColor = Colors.white;

                  if (hasAnswered) {
                    if (isCorrect) {
                      cardColor = Colors.green[100]!;
                    } else if (isSelected && !isCorrect) {
                      cardColor = Colors.red[100]!;
                    }
                  }

                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Card(
                      elevation: isSelected ? 6 : 2,
                      color: cardColor,
                      child: InkWell(
                        onTap: () => answerQuestion(index),
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        isSelected ? Colors.blue : Colors.grey,
                                    width: 2,
                                  ),
                                  color:
                                      isSelected
                                          ? Colors.blue
                                          : Colors.transparent,
                                ),
                                child:
                                    isSelected
                                        ? Icon(
                                          Icons.check,
                                          size: 16,
                                          color: Colors.white,
                                        )
                                        : null,
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  questions[currentQuestion]['options'][index],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.blueGrey,
                                  ),
                                ),
                              ),
                              if (hasAnswered && isCorrect)
                                Icon(Icons.check_circle, color: Colors.green),
                              if (hasAnswered && isSelected && !isCorrect)
                                Icon(Icons.cancel, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (hasAnswered)
              Padding(
                padding: EdgeInsets.only(top: 16),
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    currentQuestion < questions.length - 1
                        ? 'Next Question'
                        : 'View Results',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class PracticeModeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice Mode'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.school, size: 48, color: Colors.orange[700]),
                    SizedBox(height: 12),
                    Text(
                      'Practice Mode Setup',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Choose your practice preferences and start learning',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            _buildPracticeOption(
              'Civics Questions',
              'Practice all 100 possible civics questions',
              Icons.quiz,
              Colors.blue,
              () {},
            ),
            _buildPracticeOption(
              'History Questions',
              'Focus on American history questions',
              Icons.history_edu,
              Colors.green,
              () {},
            ),
            _buildPracticeOption(
              'Government Questions',
              'Learn about the US government system',
              Icons.account_balance,
              Colors.purple,
              () {},
            ),
            _buildPracticeOption(
              'Mixed Practice',
              'Random questions from all categories',
              Icons.shuffle,
              Colors.orange,
              () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPracticeOption(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReadingModuleScreen extends StatelessWidget {
  final List<Map<String, String>> readingTexts = [
    {
      'title': 'Declaration of Independence',
      'text':
          'We hold these truths to be self-evident, that all men are created equal, that they are endowed by their Creator with certain unalienable Rights, that among these are Life, Liberty and the pursuit of Happiness.',
    },
    {
      'title': 'Constitution Preamble',
      'text':
          'We the People of the United States, in Order to form a more perfect Union, establish Justice, insure domestic Tranquility, provide for the common defence, promote the general Welfare, and secure the Blessings of Liberty to ourselves and our Posterity, do ordain and establish this Constitution for the United States of America.',
    },
    {
      'title': 'Bill of Rights',
      'text':
          'Congress shall make no law respecting an establishment of religion, or prohibiting the free exercise thereof; or abridging the freedom of speech, or of the press; or the right of the people peaceably to assemble, and to petition the Government for a redress of grievances.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reading Module'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.chrome_reader_mode,
                      size: 48,
                      color: Colors.purple[700],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Reading Practice',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Practice reading important American documents',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: readingTexts.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.only(bottom: 12),
                    child: ExpansionTile(
                      title: Text(
                        readingTexts[index]['title']!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      leading: Icon(Icons.article, color: Colors.purple[700]),
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            readingTexts[index]['text']!,
                            style: TextStyle(fontSize: 16, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WritingModuleScreen extends StatefulWidget {
  @override
  _WritingModuleScreenState createState() => _WritingModuleScreenState();
}

class _WritingModuleScreenState extends State<WritingModuleScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> writingPrompts = [
    'America is the land of the free.',
    'Citizens must vote.',
    'Democracy is a form of government.',
    'The Constitution protects our rights.',
    'Freedom of speech is important.',
  ];

  int currentPrompt = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Writing Module'),
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.edit, size: 48, color: Colors.red[700]),
                    SizedBox(height: 12),
                    Text(
                      'Writing Practice',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Practice writing sentences for the citizenship test',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Write this sentence:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Text(
                        writingPrompts[currentPrompt],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your writing:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: _controller,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: 'Write the sentence here...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentPrompt =
                            (currentPrompt + 1) % writingPrompts.length;
                        _controller.clear();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Next Prompt'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      _controller.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[700],
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Clear'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SpeakingModuleScreen extends StatelessWidget {
  final List<String> speakingTopics = [
    'Why do you want to become a US citizen?',
    'What does freedom mean to you?',
    'Tell me about American democracy.',
    'What are your responsibilities as a citizen?',
    'How do you plan to contribute to your community?',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Speaking Module'),
        backgroundColor: Colors.teal[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.mic, size: 48, color: Colors.teal[700]),
                    SizedBox(height: 12),
                    Text(
                      'Speaking Practice',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Practice speaking about citizenship topics',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Speaking Topics',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: speakingTopics.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.teal[100],
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: Colors.teal[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        speakingTopics[index],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: Icon(Icons.play_arrow, color: Colors.teal[700]),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder:
                              (context) => AlertDialog(
                                title: Text('Speaking Practice'),
                                content: Text(
                                  'Practice speaking about:\n\n"${speakingTopics[index]}"\n\nTake your time and speak clearly. Focus on expressing your thoughts in English.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('Done'),
                                  ),
                                ],
                              ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
