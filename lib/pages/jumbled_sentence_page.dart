import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../widgets/jumbled_sentence.dart';

class JumbledSentencePage extends StatefulWidget {
  const JumbledSentencePage({super.key});
  @override
  State<JumbledSentencePage> createState() => _JumbledSentencePageState();
}

class _JumbledSentencePageState extends State<JumbledSentencePage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<String> sentences = [
    "Drag and drop the words",
    "Learning is fun",
    // "The quick brown fox jumps",
    "My name is Karthi",
  ];

  void onNextSentence() {
    if (currentPage < sentences.length - 1) {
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
      appBar: AppBar(title: Text("Jumbled Sentences")),
      body: PageView.builder(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        itemCount: sentences.length,
        itemBuilder: (context, index) {
          return Center(
            child: JumbledSentence(
              sentence: sentences[index],
              onComplete: onNextSentence,
            ),
          );
        },
      ),
    );
  }
}
