import 'package:flutter/material.dart';
import '../widgets/match.dart';
import '../pages/home_page.dart';

class Operator extends StatelessWidget {
  final String symbol;
  const Operator(this.symbol, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(symbol, style: Theme.of(context).textTheme.titleLarge);
  }
}

class CountCoinsPage extends StatefulWidget {
  const CountCoinsPage({super.key});
  @override
  State<CountCoinsPage> createState() => _CountCoinsPageState();
}

class _CountCoinsPageState extends State<CountCoinsPage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  List<Widget> matchQuestions = [];

  @override
  void initState() {
    super.initState();
    matchQuestions = [
      Match(
        leftItems: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 5,
            children: [
              Image.asset('assets/coins/10.png', width: 60, height: 60),
              Operator("-"),
              Image.asset('assets/coins/5.png', width: 60, height: 60),
            ],
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 5,
            children: [
              Image.asset('assets/coins/10.png', width: 60, height: 60),
              Operator("+"),
              Image.asset('assets/coins/5.png', width: 60, height: 60),
            ],
          ),
        ],
        rightItems: [Text("5 Coins"), Text("15 Coins")],
        onComplete: onNextQuestion,
      ),
      Match(
        leftItems: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Image.asset('assets/coins/10.png', width: 60, height: 60),
              Operator("+"),
              Image.asset('assets/coins/1.png', width: 60, height: 60),
              Operator("+"),
              Image.asset('assets/coins/5.png', width: 60, height: 60),
            ],
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Image.asset('assets/coins/10.png', width: 60, height: 60),
              Operator("+"),
              Image.asset('assets/coins/10.png', width: 60, height: 60),
              Operator("-"),
              Image.asset('assets/coins/10.png', width: 60, height: 60),
            ],
          ),
        ],
        rightItems: [Text("16 Coins"), Text("10 Coin")],
        onComplete: onNextQuestion,
      ),
    ];
  }

  void onNextQuestion() {
    if (currentPage < matchQuestions.length - 1) {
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
      appBar: AppBar(title: Text("Match the Following")),
      body: PageView.builder(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        itemCount: matchQuestions.length,
        itemBuilder: (context, index) {
          return matchQuestions[index];
        },
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(home: CountCoinsPage()));
}
