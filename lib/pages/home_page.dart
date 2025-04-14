import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import './count_coins_page.dart';
import './jumbled_sentence_page.dart';
import './memory_game_page.dart';
import './visual_echo_page.dart';
import './story_page.dart';
import './choose_page.dart';
import '../services/auth.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final name =
        Provider.of<AuthProvider>(context, listen: false).userModel?.name ??
        "Guest";

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 52),
                Row(
                  children: [
                    Text(
                      "Hi, $name",
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        Provider.of<AuthProvider>(
                          context,
                          listen: false,
                        ).logout();
                      },
                      icon: Icon(Icons.logout),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  childAspectRatio: .75,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    HomeCard(
                      title: "Jumbled words",
                      content: Image.asset(
                        "assets/card_logos/jumbled_words.jpg",
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => JumbledSentencePage(),
                          ),
                        );
                      },
                    ),
                    HomeCard(
                      title: "Memory Game",
                      content: Image.asset("assets/card_logos/memory_game.png"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MemoryGamePage(),
                          ),
                        );
                      },
                    ),
                    HomeCard(
                      title: "Visual Echo",
                      content: Image.asset("assets/card_logos/visual_echo.png"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VisualEchoPage(),
                          ),
                        );
                      },
                    ),
                    HomeCard(
                      title: "Story",
                      content: Image.asset("assets/card_logos/story.webp"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => StoryPage()),
                        );
                      },
                    ),
                    HomeCard(
                      title: "Choose +-/x",
                      content: Image.asset("assets/card_logos/choose.jpg"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ChoosePage()),
                        );
                      },
                    ),
                    HomeCard(
                      title: "Coin Quest",
                      content: Image.asset("assets/card_logos/coin_quest.png"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CountCoinsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeCard extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final Widget content;

  const HomeCard({
    super.key,
    required this.title,
    required this.content,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(12, 16, 12, 12),
          width: double.infinity,
          child: Column(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              Expanded(child: SizedBox(child: content)),
            ],
          ),
        ),
      ),
    );
  }
}
