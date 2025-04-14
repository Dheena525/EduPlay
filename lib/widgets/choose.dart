import 'package:flutter/material.dart';

class Choose extends StatefulWidget {
  final String sentence;
  final String answer;
  final List<String> options;
  final VoidCallback onComplete;

  const Choose({
    super.key,
    required this.sentence,
    required this.answer,
    required this.options,
    required this.onComplete,
  });

  @override
  State<Choose> createState() => _ChooseState();
}

class _ChooseState extends State<Choose> {
  String? selectedOption;
  bool isCorrect = false;

  void checkAnswer(String option) {
    setState(() {
      selectedOption = option;
      isCorrect = selectedOption == widget.answer;
      if (isCorrect) {
        Future.delayed(Duration(seconds: 1), () {
          widget.onComplete();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> parts = widget.sentence.split("____");
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(parts[0], style: Theme.of(context).textTheme.titleLarge),
            SizedBox(width: 5),
            Text("____"),
            SizedBox(width: 5),
            Text(
              parts.length > 1 ? parts[1] : "",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        SizedBox(height: 20),
        Column(
          children:
              widget.options.map((option) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color:
                            selectedOption == option
                                ? (isCorrect ? Colors.green : Colors.red)
                                : Colors.grey,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () => checkAnswer(option),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                          child: Text(
                            option,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}

// class ChoosesApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(title: Text("Fill in the Blank")),
//         body: Center(
//           child: Choose(
//             sentence: "Flutter is an ____ framework.",
//             answer: "open-source",
//             options: ["proprietary", "open-source", "closed-source"],
//             onComplete: () {
//               print("Correct");
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
