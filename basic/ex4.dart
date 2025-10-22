void main() {
  String firstName = "Phy";
  String lastName = "Vathana";
  int age = 19;

  // Concatenate the 2 strings and the age
  String result = firstName + lastName + age.toString();
  // Print result
  print(result);
  List<int> numbers = [];
  numbers.add(20);
  numbers.forEach(print);
  Map<String, int> maps = new Map();
  maps["Ace"] = 1;
  maps["K"] = 13;
  maps.forEach((key, value) => print("Key : $key Value : $value"));
  var sqar = (num) => num * num;
  print(sqar(10));

  void greeting([name = "Guest"]) {
    print(name);
  }

  greeting("nak");

  int nums = 10;
  var isEven = (int num) => (num % 2 == 0) ? "Even" : "Odd";
  print(isEven(nums));
}
