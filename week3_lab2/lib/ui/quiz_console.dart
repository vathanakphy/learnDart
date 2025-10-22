import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;
  
  QuizConsole({required this.quiz});

  void startQuiz() {
    String? userName;
    print('--- Welcome to the Quiz ---\n');
    do {
      print('Your name : ');
      userName = stdin.readLineSync();
      for (var question in quiz.questions) {
        print('Question: ${question.title} - (${question.points} points)');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(question: question, answerChoice: userInput);
          quiz.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      print('--- Quiz Finished ---');
      print(
          '${userName} score in percentage: ${quiz.getScoreInPercentage()} %');
      print('${userName} score in points:  ${quiz.totalPoint}');
      print('------------------------');
      quiz.submitQuiz(userName!);
      quiz.playerScore();
    } while (userName != '');
  }
}
