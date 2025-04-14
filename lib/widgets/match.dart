import 'package:flutter/material.dart';
import 'dart:math';

class Match extends StatefulWidget {
  final List<Widget> leftItems;
  final List<Widget> rightItems;
  final VoidCallback onComplete;

  Match({
    required this.leftItems,
    required this.rightItems,
    required this.onComplete,
  });

  @override
  _MatchState createState() => _MatchState();
}

class _MatchState extends State<Match> {
  late List<bool> leftDisabled;
  late List<bool> rightDisabled;
  late List<int> shuffledIndices;
  int? selectedLeftIndex;
  int? errorIndex;
  int? errorLeftIndex;
  int? successIndex;
  int? successLeftIndex;
  bool isInteractionDisabled = false;

  @override
  void initState() {
    super.initState();
    leftDisabled = List.filled(widget.leftItems.length, false);
    rightDisabled = List.filled(widget.rightItems.length, false);
    shuffleRightItems();
  }

  void shuffleRightItems() {
    shuffledIndices = List.generate(widget.rightItems.length, (index) => index);
    shuffledIndices.shuffle();
  }

  void checkCompletion() {
    if (leftDisabled.every((disabled) => disabled)) {
      widget.onComplete();
    }
  }

  void onLeftItemSelected(int index) {
    if (!leftDisabled[index] && !isInteractionDisabled) {
      setState(() {
        selectedLeftIndex = index;
        errorIndex = null;
        errorLeftIndex = null;
        successIndex = null;
        successLeftIndex = null;
      });
    }
  }

  void onRightItemSelected(int index) {
    if (selectedLeftIndex != null &&
        !rightDisabled[index] &&
        !isInteractionDisabled) {
      if (shuffledIndices[index] == selectedLeftIndex) {
        setState(() {
          successLeftIndex = selectedLeftIndex;
          successIndex = index;
          isInteractionDisabled = true;
        });
        Future.delayed(Duration(seconds: 1), () {
          setState(() {
            leftDisabled[selectedLeftIndex!] = true;
            rightDisabled[index] = true;
            selectedLeftIndex = null;
            successIndex = null;
            successLeftIndex = null;
            isInteractionDisabled = false;
          });
          checkCompletion();
        });
      } else {
        setState(() {
          errorIndex = index;
          errorLeftIndex = selectedLeftIndex;
          isInteractionDisabled = true;
        });
        Future.delayed(Duration(seconds: 1), () {
          setState(() {
            errorIndex = null;
            errorLeftIndex = null;
            selectedLeftIndex = null;
            isInteractionDisabled = false;
          });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.leftItems.length, (index) {
                return GestureDetector(
                  onTap: () => onLeftItemSelected(index),
                  child: Card(
                    color:
                        leftDisabled[index]
                            ? Colors.grey.shade300
                            : Colors.white,
                    shape:
                        leftDisabled[index]
                            ? null
                            : RoundedRectangleBorder(
                              side: BorderSide(
                                color:
                                    errorLeftIndex == index
                                        ? Colors.red
                                        : successLeftIndex == index ||
                                            selectedLeftIndex == index
                                        ? Colors.green
                                        : Colors.grey,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Center(child: widget.leftItems[index]),
                    ),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(shuffledIndices.length, (index) {
                return GestureDetector(
                  onTap: () => onRightItemSelected(index),
                  child: Card(
                    color:
                        rightDisabled[index]
                            ? Colors.grey.shade300
                            : Colors.white,
                    shape:
                        rightDisabled[index]
                            ? null
                            : RoundedRectangleBorder(
                              side: BorderSide(
                                color:
                                    errorIndex == index
                                        ? Colors.red
                                        : successIndex == index
                                        ? Colors.green
                                        : Colors.grey,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: widget.rightItems[shuffledIndices[index]],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Match the Following")),
//         body: Match(
//           leftItems: [
//             Text("Apple"),
//             Text("Banana"),
//             Text("Carrot"),
//             Text("Dog"),
//           ],
//           rightItems: [
//             Image.network(
//               "https://media.istockphoto.com/id/184276818/photo/red-apple.jpg?s=612x612&w=0&k=20&c=NvO-bLsG0DJ_7Ii8SSVoKLurzjmV0Qi4eGfn6nW3l5w=",
//             ),
//             Image.network(
//               "https://img.freepik.com/free-photo/single-banana-isolated-white-background_839833-17794.jpg",
//             ),
//             Image.network(
//               "https://static.vecteezy.com/system/resources/previews/044/764/062/non_2x/fresh-carrots-bundle-with-transparency-free-png.png",
//             ),
//             Image.network(
//               "https://w7.pngwing.com/pngs/502/150/png-transparent-havanese-dog-pet-sitting-labrador-retriever-puppy-cat-pet-dog-animals-carnivoran-pet.png",
//             ),
//           ],
//           onComplete: () {
//             print("All answers matched correctly!");
//           },
//         ),
//       ),
//     );
//   }
// }
