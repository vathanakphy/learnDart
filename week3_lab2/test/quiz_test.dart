import 'package:my_first_project/data/QuizzRepository.dart';
import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  Quiz quiz;
  List<Question> questions = [];
  questions.add(Question(
      title: '2+2=?',
      choices: List.of(['2', '3', '4', '5']),
      goodChoice: '4',
      points: 10));
  questions.add(Question(
      title: '9-6=?',
      choices: List.of(['2', '3', '4', '5']),
      goodChoice: '3',
      points: 50));

  quiz = Quiz(questions: questions);
  setUp(() {});
  test('Test answer correct all', () {
    // Check something
    quiz.answers.clear();
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(0), answerChoice: '4'));
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(1), answerChoice: '3'));

    expect(quiz.getScoreInPercentage(), equals(100.00),
        reason: "all answer is correct");
    expect(quiz.totalPoint, equals(60), reason: "all answer is correct");
  });

  test('Test Answer 1 wrong and 1 correct', () {
    // Check something
    quiz.answers.clear();

    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(0), answerChoice: '1'));
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(1), answerChoice: '3'));

    expect(quiz.getScoreInPercentage(), equals(50.00),
        reason: "1 is correct and 1 is wrong");
    expect(quiz.totalPoint, equals(50), reason: "1 is correct and 1 is wrong");
  });

  test('Test wrong all', () {
    // Check something
    quiz.answers.clear();
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(0), answerChoice: '1'));
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(1), answerChoice: '1'));

    expect(quiz.getScoreInPercentage(), equals(0),
        reason: "all answer is wrong");
    expect(quiz.totalPoint, equals(0), reason: "all answer is wrong");
  });

  test('Test add player and quizz submition', () {
    quiz.answers.clear();
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(0), answerChoice: '1'));
    quiz.addAnswer(
        Answer(question: quiz.questions.elementAt(1), answerChoice: '3'));
    String playerName = 'Mr. RONAN';
    quiz.submitQuiz(playerName);
    expect(quiz.playerSubmit.length, equals(1));
    expect(
        quiz.playerSubmit
            .where((p) => p.playerName == playerName)
            .first
            .answers
            .length,
        equals(2));
    expect(
        quiz.playerSubmit
            .where((p) => p.playerName == playerName)
            .first
            .totalPoint,
        equals(50));
  });
  test('File Handler', () {
    QuizRepository quizRepo = QuizRepository('../lib/data');
    quizRepo.writeQuiz(quiz);
    Quiz loadedQuiz = quizRepo.readQuiz();
    expect(loadedQuiz.id, quiz.id);
    expect(loadedQuiz.questions.length, quiz.questions.length);
    expect(loadedQuiz.questions.first.title, quiz.questions.first.title);
    expect(loadedQuiz.questions.first.choices, quiz.questions.first.choices);
    expect(loadedQuiz.questions.first.goodChoice, quiz.questions.first.goodChoice);
    expect(loadedQuiz.questions.first.points, quiz.questions.first.points);

  });
}
