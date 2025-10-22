import 'quiz.dart';

void main() {
  List<Question> questions = [];
  questions.add(Question('2+2=?', ['2', '3', '4', '5'], '4'));
  questions.add(Question('3-2=?', ['2', '3', '4', '5'], '3'));

  List<Answer> answers = [];
  answers.add(Answer('4', questions.elementAt(0)));
  answers.add(Answer('1', questions.elementAt(1)));

  Quiz q1 = Quiz(answers,questions);
  print(q1.score==1?'Logic Correct':'Logic Error');
}
