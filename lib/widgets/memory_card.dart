import 'dart:async';
import 'package:flutter/material.dart';

class MemoryCard extends StatelessWidget {
  final Widget child;
  final bool isFlipped;
  final bool isMatched;
  final VoidCallback onTap;

  const MemoryCard({
    super.key,
    required this.child,
    required this.isFlipped,
    required this.isMatched,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color:
            isMatched ? Colors.grey : (isFlipped ? Colors.blue : Colors.white),
        shape:
            isMatched
                ? RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                )
                : RoundedRectangleBorder(
                  side: BorderSide(color: Colors.blue, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
        child: Center(
          child:
              isFlipped || isMatched
                  ? child
                  : Icon(Icons.help, size: 32, color: Colors.blue),
        ),
      ),
    );
  }
}

class MemoryCardGame extends StatefulWidget {
  final List<Widget> cardWidgets;
  final VoidCallback onComplete;

  const MemoryCardGame({
    super.key,
    required this.cardWidgets,
    required this.onComplete,
  });

  @override
  State<MemoryCardGame> createState() => _MemoryCardGameState();
}

class _MemoryCardGameState extends State<MemoryCardGame> {
  late List<Widget> gameCards;
  late List<bool> cardFlipped;
  late List<bool> cardMatched;
  late List<int> selectedCards;
  int score = 0;
  bool isProcessing = false;

  @override
  void initState() {
    super.initState();
    initializeGame();
  }

  void initializeGame() {
    gameCards = [...widget.cardWidgets, ...widget.cardWidgets];
    gameCards.shuffle();
    cardFlipped = List.generate(gameCards.length, (index) => false);
    cardMatched = List.generate(gameCards.length, (index) => false);
    selectedCards = [];
    score = 0;
  }

  void onCardTapped(int index) {
    if (isProcessing || cardFlipped[index] || cardMatched[index]) return;
    setState(() => cardFlipped[index] = true);
    selectedCards.add(index);

    if (selectedCards.length == 2) {
      isProcessing = true;
      Future.delayed(Duration(seconds: 1), () {
        if (gameCards[selectedCards[0]].toString() ==
            gameCards[selectedCards[1]].toString()) {
          score += 10;
          cardMatched[selectedCards[0]] = true;
          cardMatched[selectedCards[1]] = true;
        } else {
          cardFlipped[selectedCards[0]] = false;
          cardFlipped[selectedCards[1]] = false;
        }
        selectedCards.clear();
        isProcessing = false;
        setState(() {});

        if (cardMatched.every((matched) => matched)) {
          widget.onComplete();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // children: [Text('Score: $score', style: TextStyle(fontSize: 20))],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: gameCards.length,
            itemBuilder: (context, index) {
              return MemoryCard(
                isFlipped: cardFlipped[index],
                isMatched: cardMatched[index],
                onTap: () => onCardTapped(index),
                child: gameCards[index],
              );
            },
          ),
        ),
      ],
    );
  }
}

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MemoryGameScreen(),
//     );
//   }
// }
//
// class MemoryGameScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     List<Widget> cardWidgets = [
//       Text('🍎', style: TextStyle(fontSize: 32)),
//       Text('🍌', style: TextStyle(fontSize: 32)),
//       Text('🍇', style: TextStyle(fontSize: 32)),
//       Text('🍉', style: TextStyle(fontSize: 32)),
//       Text('🍒', style: TextStyle(fontSize: 32)),
//       Text('🍓', style: TextStyle(fontSize: 32)),
//       Text('🥑', style: TextStyle(fontSize: 32)),
//       Text('🥕', style: TextStyle(fontSize: 32)),
//     ];
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Memory Game')),
//       body: MemoryCardGame(
//         cardWidgets: cardWidgets,
//         onComplete: () {
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder:
//                 (context) => AlertDialog(
//                   title: Text('Congratulations!'),
//                   content: Text('You completed the game!'),
//                   actions: [
//                     TextButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       child: Text('OK'),
//                     ),
//                   ],
//                 ),
//           );
//         },
//       ),
//     );
//   }
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MemoryGameScreen(),
//     );
//   }
// }
//
// class MemoryGameScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     List<Widget> cardWidgets = [
//       Text('🍎', style: TextStyle(fontSize: 32)),
//       Text('🍌', style: TextStyle(fontSize: 32)),
//       Text('🍇', style: TextStyle(fontSize: 32)),
//       Text('🍉', style: TextStyle(fontSize: 32)),
//       Text('🍒', style: TextStyle(fontSize: 32)),
//       Text('🍓', style: TextStyle(fontSize: 32)),
//       Text('🥑', style: TextStyle(fontSize: 32)),
//       Text('🥕', style: TextStyle(fontSize: 32)),
//     ];
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Memory Game')),
//       body: MemoryCardGame(
//         cardWidgets: cardWidgets,
//         onComplete: () {
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder:
//                 (context) => AlertDialog(
//                   title: Text('Congratulations!'),
//                   content: Text('You completed the game!'),
//                   actions: [
//                     TextButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       child: Text('OK'),
//                     ),
//                   ],
//                 ),
//           );
//         },
//       ),
//     );
//   }
// }
