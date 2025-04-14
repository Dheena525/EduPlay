import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../widgets/choose.dart';

class ChoosePage extends StatefulWidget {
  const ChoosePage({super.key});

  @override
  State<ChoosePage> createState() => _ChoosePageState();
}

class _ChoosePageState extends State<ChoosePage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "sentence": "5 + 3 = ____",
      "answer": "8",
      "options": ["6", "7", "8", "9"],
    },
    {
      "sentence": "10 - 4 = ____",
      "answer": "6",
      "options": ["5", "6", "7", "8"],
    },
    {
      "sentence": "3 × 3 = ____",
      "answer": "9",
      "options": ["6", "7", "8", "9"],
    },
    {
      "sentence": "12 ÷ 4 = ____",
      "answer": "3",
      "options": ["2", "3", "4", "5"],
    },
    {
      "sentence": "7 + 6 = ____",
      "answer": "13",
      "options": ["12", "13", "14", "15"],
    },
  ];

  void onNextQuestion() {
    if (currentPage < questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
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
              title: const Text('Congratulations!'),
              content: const Text('You completed the game!'),
              actions: [
                TextButton(
                  child: const Text('OK'),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  },
                ),
              ],
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Arithmetics")),
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final question = questions[index];
          return Center(
            child: Choose(
              sentence: question['sentence'],
              answer: question['answer'],
              options: List<String>.from(question['options']),
              onComplete: onNextQuestion,
            ),
          );
        },
      ),
    );
  }
}
