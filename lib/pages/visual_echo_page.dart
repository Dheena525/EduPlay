import 'package:flutter/material.dart';
import '../widgets/speech.dart';
import '../pages/home_page.dart';

class VisualEchoPage extends StatefulWidget {
  const VisualEchoPage({super.key});

  @override
  State<VisualEchoPage> createState() => _VisualEchoPageState();
}

class _VisualEchoPageState extends State<VisualEchoPage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, String>> questions = [
    {'image': 'assets/speech/carpenter.png', 'answer': 'carpenter'},
    {'image': 'assets/speech/doctor.png', 'answer': 'doctor'},
    {'image': 'assets/speech/food.png', 'answer': 'food'},
  ];

  void onNextQuestion() {
    if (currentPage < questions.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      setState(() {
        currentPage++;
      });
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder:
            (context) => AlertDialog(
              title: Text('Congratulations!'),
              content: Text('You completed the game!'),
              actions: [
                TextButton(
                  child: Text('OK'),
                  onPressed:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      ),
                ),
              ],
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Speech Answer Quiz')),
      body: PageView.builder(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          return Center(
            child: SpeechAnswerWidget(
              image: Image.asset(questions[index]['image']!),
              answer: questions[index]['answer']!,
              onComplete: onNextQuestion,
            ),
          );
        },
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(home: VisualEchoPage()));
}
