import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Story Buddy',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController topicController = TextEditingController();

  // ==========================
  // PUT YOUR API KEY HERE
  // ========================== 
  final model = GenerativeModel(
    model:  'gemini-2.5-flash',
    apiKey: 'AQ.Ab8RN6J4IMqzBROXynT3ye5Pz8K2tW84W2ZB36gt-frYd6zHOQ',
  );
  // ==========================

  Future<void> generateStory() async {
    String topic = topicController.text.trim();

    if (topic.isEmpty) {
      topic = "Robot";
    }

    try {
      final prompt = '''
Write a creative and interesting story about $topic.

Requirements:
- Story length should be around 500 words.
- Include a beginning, middle and ending.
- Include adventure and challenges.
- Use simple English.
- Make the ending happy.
''';

      final response = await model.generateContent(
        [Content.text(prompt)],
      );

      String story = response.text ?? "No story generated.";

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("AI Story"),
          content: SingleChildScrollView(
            child: Text(story),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            )
          ],
        ),
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Error"),
          content: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Story Buddy"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.menu_book,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              "Welcome to AI Story Buddy!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Create amazing stories with AI",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: topicController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter a topic",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: generateStory,
              child: const Text("Generate Story"),
            ),
          ],
        ),
      ),
    );
  }
}