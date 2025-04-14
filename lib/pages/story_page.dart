import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../services/auth.dart';

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});
  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  final String apiKey = dotenv.get("GENAI_KEY");

  Future<String> generateStory() async {
    final model = GenerativeModel(model: 'gemini-2.0-flash', apiKey: apiKey);

    final authProv = Provider.of<AuthProvider>(context, listen: false);
    final prompt =
        "Generate a 150 word story for a ${authProv.userModel!.gender} kid born on ${authProv.userModel!.dob} (yyyy-mm-dd) (use it to provide engaging story based on thie age) based in ${authProv.userModel!.region}. It should either be a moral/self-descipline story, most of the children are underprivileged finance wise. Maybe include fantasy stuff. Just story, no additional messages included";

    try {
      final response = await model.generateContent([Content.text(prompt)]);

      return response.text ?? "Story could not be generated.";
    } catch (e) {
      return "Error generating story: $e";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Story")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: FutureBuilder(
          future: generateStory(),
          builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            return Expanded(
              child: SingleChildScrollView(
                child: Text(
                  snapshot.data!,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
