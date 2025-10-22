import 'package:my_first_project/data/QuizzRepository.dart';
import 'package:uuid/uuid.dart';

class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;
  final String _id;

  Question({
    required this.title,
    required this.choices,
    required this.goodChoice,
    this.points = 1,
  }) : _id = Uuid().v1();
  get id => _id;
  Question.read(
    this._id,
    this.title,
    this.choices,
    this.goodChoice,
    this.points,
  );
}

class Answer {
  final String _id;
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice})
      : _id = Uuid().v1();

  String get id => this._id;

  bool isGood() => this.answerChoice == question.goodChoice;

  int get point => isGood() ? question.points : 0;
}

class Quiz {
  final String _id;
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions}) : _id = Uuid().v1();
  Quiz.read(this._id, this.questions);

  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  int get maxPoint => questions.fold(0, (acc, q) => acc + q.points);
  int get totalPoint => answers.fold(0, (acc, ans) => acc + ans.point);

  String get id => this._id;
  void submitQuiz(String playerName) {
    var quizRepo = QuizRepository();
    quizRepo.addSubmition(Submition(_id, playerName, answers));
    reset();
  }

  void playerScore() {
    playerSubmit.forEach((p) => print(
        'Player: ${p.playerName} Score: ${p.answers.fold(0, (acc, ans) => acc + ans.point)}'));
  }

  List<Submition> get playerSubmit => Submition.submitions
      .where((submition) => submition.quizId == this._id)
      .toList();

  void reset() {
    answers = [];
  }

  int getScoreInPercentage() {
    if (questions.isEmpty) return 0;
    int correct = answers.where((a) => a.isGood()).length;
    return ((correct / questions.length) * 100).toInt();
  }
}

class Submition {
  static List<Submition> submitions = [];
  final String _id;
  final String quizId;
  String playerName;
  List<Answer> answers;
  int get totalPoint => answers.fold(0, (acc, ans) => acc + ans.point);
  Submition(this.quizId, this.playerName, this.answers)
      : this._id = Uuid().v1() {
    submitions.add(this);
  }
  Submition.read(this._id, this.quizId, this.playerName, this.answers){
      submitions.add(this);
  }
  get id => this._id;
}
