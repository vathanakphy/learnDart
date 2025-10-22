class Quiz {
  List<Answer> _answers = [];
  List<Question> _questions = [];
  addAnswer(Answer ans) {
    this._answers.add(ans);
  }

  Quiz(this._answers, this._questions);

  List<Question> get question => this._questions;

  List<Answer> get answer => this._answers;

  int get score {
    return answer.where((ans) => ans.isGoodAnswer).toList().length;
  }
}

class Answer {
  Question question;
  String answerChoice;
  Answer(this.answerChoice, this.question);
  bool get isGoodAnswer {
    return answerChoice == question.goodChoice;
  }
}

class Question {
  String title;
  List<String> choices = [];
  String goodChoice;
  Question(this.title, this.choices, this.goodChoice);
}




 