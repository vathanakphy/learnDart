import 'dart:convert';
import 'dart:io';

import 'package:my_first_project/domain/quiz.dart';

class QuizRepository {
  final String filePath;
  // I give concept of creation pattern to AI for generate code
  static QuizRepository? _instance;
  QuizRepository._internal(this.filePath);

  factory QuizRepository([String filePath = './']) {
    _instance ??= QuizRepository._internal(filePath);
    return _instance!;
  }

  static QuizRepository get instance {
    if (_instance == null) {
      throw Exception('QuizRepository has not been initialized yet.');
    }
    return _instance!;
  }
  //

  Quiz readQuiz() {
    final file = File('$filePath/quiz.json');
    final content = file.readAsStringSync();
    final data = jsonDecode(content);

    var questionsJson = data['questions'] as List;
    var questions = questionsJson.map((q) {
      return Question(
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        points: q['points'],
      );
    }).toList();

    return Quiz.read(data['id'], questions);
  }

  void writeQuiz(Quiz quiz) {
    final file = File('$filePath/quiz.json');
    final data = {
      'id': quiz.id,
      'questions': quiz.questions
          .map((q) => {
                'title': q.title,
                'choices': q.choices,
                'goodChoice': q.goodChoice,
                'points': q.points,
              })
          .toList(),
    };

    file.writeAsStringSync(jsonEncode(data), flush: true);
  }

  List<Submition> readSubmissions(Quiz quiz) {
    final file = File('$filePath/submission.json');
    final content = file.readAsStringSync();
    final data = jsonDecode(content) as List;

    return data.map((sub) {
      var answersJson = sub['answers'] as List;
      var answers = answersJson.map((a) {
        final question = quiz.questions.firstWhere(
            (q) => q.title == a['questionTitle'],
            orElse: () => throw Exception('Question not found in quiz'));

        return Answer(
          question: question,
          answerChoice: a['selectedChoice'],
        );
      }).toList();

      return Submition.read(
        sub['id'],
        sub['quizId'],
        sub['playerName'],
        answers,
      );
    }).toList();
  }

  //AI Generate + Modify
  void addSubmition(Submition submition) {
    final file = File('$filePath/submission.json');
    List<dynamic> existing = [];

    if (file.existsSync()) {
      final content = file.readAsStringSync().trim();
      if (content.isNotEmpty) {
        final decoded = jsonDecode(content);
        if (decoded is List) {
          existing = decoded;
        } else if (decoded is Map && decoded.containsKey('submitions')) {
          existing = decoded['submitions'];
        }
      }
    }

    final newData = {
      'id': submition.id,
      'quizId': submition.quizId,
      'playerName': submition.playerName,
      'answers': submition.answers
          .map((a) => {
                'questionTitle': a.question.title,
                'selectedChoice': a.answerChoice,
                'point': a.point,
              })
          .toList(),
      'totalPoint': submition.totalPoint,
    };

    existing.add(newData);

    // If you want the root to be a list:
    file.writeAsStringSync(jsonEncode(existing), flush: true);
  }
}
