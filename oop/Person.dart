class Person {
  String firstName;
  String lastName;
  Person({required this.firstName, required this.lastName});
  get fullName => firstName + lastName;
}

