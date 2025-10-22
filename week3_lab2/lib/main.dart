import 'package:my_first_project/data/QuizzRepository.dart';

import 'domain/quiz.dart';
import 'ui/quiz_console.dart';

void main() {
  // List<Question> questions = [
  //   Question(
  //       title: "Capital of France?",
  //       choices: ["Paris", "London", "Rome"],
  //       goodChoice: "Paris",
  //       points: 10),
  //   Question(
  //       title: "2 + 2 = ?",
  //       choices: ["2", "4", "5"],
  //       goodChoice: "4",
  //       points: 50),
  // ];

  QuizRepository quizRepo = QuizRepository('./data');
  Quiz quiz = quizRepo.readQuiz();
  quizRepo.readSubmissions(quiz);
  // Quiz quiz = Quiz(questions: questions);
  // quizRepo.writeQuiz(quiz);

  QuizConsole console = QuizConsole(quiz: quiz);

  console.startQuiz();
}
