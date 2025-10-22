void main() {
  // List of student scores
  List<int> scores = [45, 67, 82, 49, 51, 78, 92, 30];

  // You code
  var passedStudent = scores.where((sc) => sc >= 50).toList();
  var totalStudentPassed = passedStudent.length;
  print("$passedStudent");
  print("$totalStudentPassed students  Passed");
}
