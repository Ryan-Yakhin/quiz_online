// question_data.dart

class Question {
  final String questionText;
  final List<String> options;
  final int correctAnswer;

  Question({
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });
}

// ================== Daftar Pertanyaan ==================

// Matematika
final List<Question> mtk = [
  Question(
    questionText: "2 x 2 = ?",
    options: ["2", "3", "4", "5"],
    correctAnswer: 2,
  ),
  Question(
    questionText: "5 x 2 = ?",
    options: ["5", "8", "10", "15"],
    correctAnswer: 2,
  ),
  Question(
    questionText: "10 x 2 = ?",
    options: ["15", "20", "30", "25"],
    correctAnswer: 1,
  ),
  Question(
    questionText: "20 x 2 = ?",
    options: ["30", "35", "40", "45"],
    correctAnswer: 2,
  ),
];

// Bahasa Inggris
final List<Question> bi = [
  Question(
    questionText: "The capital of Indonesia is ...",
    options: ["Jakarta", "Bangkok", "Manila", "Kuala Lumpur"],
    correctAnswer: 0,
  ),
  Question(
    questionText: "Translate: 'I am happy'",
    options: ["Saya lapar", "Saya senang", "Saya marah", "Saya tidur"],
    correctAnswer: 1,
  ),
];

// IPA
final List<Question> ipa = [
  Question(
    questionText: "Planet terdekat dengan Matahari adalah ...",
    options: ["Bumi", "Venus", "Merkurius", "Mars"],
    correctAnswer: 2,
  ),
  Question(
    questionText: "Air mendidih pada suhu ... derajat Celcius",
    options: ["90", "100", "110", "120"],
    correctAnswer: 1,
  ),
];

// Pengetahuan Umum
final List<Question> pu = [
  Question(
    questionText: "Siapa Presiden pertama Indonesia?",
    options: ["Soekarno", "Soeharto", "Habibie", "Megawati"],
    correctAnswer: 0,
  ),
  Question(
    questionText: "Bendera Indonesia berwarna ...",
    options: ["Merah Putih", "Biru Putih", "Hijau Kuning", "Hitam Merah"],
    correctAnswer: 0,
  ),
];

// ================== List Pilihan Materi ==================
final List<Map<String, dynamic>> topicList = [
  {
    "title": "Matematika",
    "questions": mtk,
  },
  {
    "title": "Bahasa Inggris",
    "questions": bi,
  },
  {
    "title": "IPA",
    "questions": ipa,
  },
  {
    "title": "Pengetahuan Umum",
    "questions": pu,
  },
  {
    "title": "Semua",
    "questions": [
      ...mtk,
      ...bi,
      ...pu,
      ...ipa
    ],
  },
];
