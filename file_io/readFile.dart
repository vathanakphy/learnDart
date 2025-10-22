import 'dart:io';

void main() {
  // File file = new File('test.txt');
  File file = new File('student.csv');
  // print(file.parent);
  List<String> student = file.readAsStringSync().split('\n');
  student.removeAt(0);
  student.forEach((student) {
    print(student);
  });
}
