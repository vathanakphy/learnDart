void greeting([String? name]) {
  if (name != null) {
    print("Hello $name welcome to Dart");
  } else {
    print("Hello Guest");
  }
}

void userInformation({required String name, int age = 0}) {
  if (age == 0) {
    print('User $name loggin to system .!');
  } else {
    print('Welcome to Code $name with Age of $age');
  }
}

int calculte([int a = 0, int b = 0]) {
  if (a == 0 && b == 0) return 0;
  return a + b;
}

int add(int a, int b) => a + b;

void printSqr(int a) => print(a * a);

int opread(int a, int b, int Function(int a, int b)) {
  return Function(a, b);
}

List<int> filterList(List<int> listNumber) {
  return listNumber.where((e) => e % 2 != 0).toList();
}

Function counter() {
  int counter = 0;
  return () {
    counter++;
    return counter;
  };
}

// void main() {
//   // greeting("Nak");
//   // userInformation(name: "Nak", age: 18);
//   // print(add(10, 30));
//   List<int> number = [10, 20, 30, 40, 51];
//   // number.forEach(printSqr);
//   // print(opread(10, 30, add));
//   filterList(number).forEach(print);
//   var c = counter();
//   print(c());
//   print(c());
// }
