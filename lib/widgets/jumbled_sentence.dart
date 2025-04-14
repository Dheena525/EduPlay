import 'package:flutter/material.dart';
import 'dart:math';

class JumbledSentence extends StatefulWidget {
  final String sentence;
  final VoidCallback onComplete;

  const JumbledSentence({
    super.key,
    required this.sentence,
    required this.onComplete,
  });

  @override
  State<JumbledSentence> createState() => _JumbledSentenceState();
}

class _JumbledSentenceState extends State<JumbledSentence> {
  late List<String> words;
  late List<String> shuffledWords;
  bool isDone = false;

  @override
  void initState() {
    super.initState();
    words = widget.sentence.split(' ');
    do {
      shuffledWords = List.from(words)..shuffle(Random());
    } while (shuffledWords.join(' ') == words.join(' '));
  }

  void checkCompletion() {
    if (shuffledWords.join(' ') == words.join(' ')) {
      isDone = true;

      Future.delayed(Duration(seconds: 1), () {
        widget.onComplete();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Wrap(
          children: List.generate(
            shuffledWords.length,
            (index) => Draggable<String>(
              data: shuffledWords[index],
              feedback: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    shuffledWords[index],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              childWhenDragging: Opacity(
                opacity: 0.5,
                child: Card.outlined(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      shuffledWords[index],
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
              child: DragTarget<String>(
                builder:
                    (context, candidateData, rejectedData) => Card.outlined(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: isDone ? Colors.green : Colors.grey,
                          width: 2,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          shuffledWords[index],
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                onAcceptWithDetails: (details) {
                  setState(() {
                    int fromIndex = shuffledWords.indexOf(details.data);
                    int toIndex = index;
                    shuffledWords.removeAt(fromIndex);
                    shuffledWords.insert(toIndex, details.data);
                    checkCompletion();
                  });
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
