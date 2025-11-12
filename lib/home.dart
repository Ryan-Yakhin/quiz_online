import 'package:flutter/material.dart';
import 'quiz.dart';
import 'soaldanjawaban.dart';

void main() {
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: AppBar(
            flexibleSpace: const Center(
              child: Text('Pilih Topik', style: TextStyle(fontSize: 30)),
            ),
            backgroundColor: Colors.blue,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
          child: Center(
            child: SizedBox(
              width: 300.0,
              child: ListView.separated(
                itemCount: topicList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 30),
                itemBuilder: (context, index) {
                  final topic = topicList[index];
                  return ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuizPage(
                            questions: topic["questions"],
                            topic: topic["title"],
                          ),
                        ),
                      );
                    },
                    child: Text(
                      topic["title"],
                      style: const TextStyle(fontSize: 20),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
