import 'package:flutter/material.dart';
import 'soaldanjawaban.dart';
import 'hasil.dart';

class QuizPage extends StatefulWidget {
  final List<Question> questions;
  final String topic;

  const QuizPage({
    super.key,
    required this.questions,
    required this.topic,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;

  bool answered = false;

  void hasil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Hasil(skor: score),
      ),
    );
  }

  void answerQuestion(int selectedIndex) {
    if (answered) return; // cegah klik ulang

    setState(() {
      answered = true;
      final Question currentQuestion = widget.questions[currentQuestionIndex];
      if (selectedIndex == currentQuestion.correctAnswer) {
        score++;

      }
    });

    Future.delayed(const Duration(seconds: 0), () {
      if (currentQuestionIndex < widget.questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
          answered = false;
        });
      } else {
        hasil();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topic),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Text(
              "Soal ${currentQuestionIndex + 1} dari ${widget.questions.length}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                currentQuestion.questionText,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),
            for (int i = 0; i < currentQuestion.options.length; i++)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  onPressed: () => answerQuestion(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(width: 1.5),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    currentQuestion.options[i],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
