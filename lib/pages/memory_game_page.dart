import 'package:flutter/material.dart';
import '../widgets/memory_card.dart';
import '../pages/home_page.dart';

class MemoryGamePage extends StatefulWidget {
  const MemoryGamePage({super.key});

  @override
  State<MemoryGamePage> createState() => _MemoryGamePageState();
}

class _MemoryGamePageState extends State<MemoryGamePage> {
  @override
  Widget build(BuildContext context) {
    List<Widget> cardWidgets = [
      Text('🍎', style: TextStyle(fontSize: 32)),
      Text('🍌', style: TextStyle(fontSize: 32)),
      Text('🍇', style: TextStyle(fontSize: 32)),
      Text('🍉', style: TextStyle(fontSize: 32)),
      Text('🍒', style: TextStyle(fontSize: 32)),
      Text('🍓', style: TextStyle(fontSize: 32)),
      Text('🥑', style: TextStyle(fontSize: 32)),
      Text('🥕', style: TextStyle(fontSize: 32)),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Memory Game')),
      body: MemoryCardGame(
        cardWidgets: cardWidgets,
        onComplete: () {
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
        },
      ),
    );
  }
}
