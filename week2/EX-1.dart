enum Skill { FLUTTER, DART, OTHER }

Map<Skill, double> skillSalary = {
  Skill.DART: 3000.00,
  Skill.FLUTTER: 5000.00,
  Skill.OTHER: 1000.00,
};

class Address {
  String street;
  String city;
  int zipCode;

  Address(this.street, this.city, this.zipCode);

  @override
  String toString() {
    return 'Strees : $street , City :$city , Zip Code : $zipCode';
  }
}

class Employee {
  String _name;
  List<Skill> _skills;
  Address _address;
  int _yearsOfExperience;

  Employee(this._name, this._address,this._yearsOfExperience, this._skills);

  Employee.mobileDeveloper(this._name, this._address, this._yearsOfExperience)
    : _skills = [Skill.FLUTTER, Skill.DART];

  set name(String name) => this._name = name;
  set yearOfExperience(int number) => this.yearOfExperience = number;
  set address(Address address) => this._address = address;
  set skill(List<Skill> skills) => this._skills = skills;
  void addSkill(Skill skill) => this._skills.add(skill);

  String get name => this._name;
  int get yearOfExpereince => this._yearsOfExperience;
  Address get address => this._address;
  List<Skill> get skills => this._skills;
  double get baseSalary {
    double totalSalary = 0.0;
    for (Skill skill in skills) {
      totalSalary += skillSalary[skill] ?? 0.0;
    }
    return totalSalary;
  }

  void printDetails() {
    print(
      'Employee: $_name, $address , Experience :  $yearOfExpereince Years , Base Salary: \$${baseSalary}, Skill : $skills',
    );
  }
}

void main() {
  var emp1 = Employee('Sokea', new Address("2004", "Phnom Penh", 20221) 
    ,2,[Skill.DART]);
  emp1.printDetails();

  var emp2 = Employee.mobileDeveloper('Ronan', new Address("No 7 ", "Paris", 12111),10);
  emp2.printDetails();
}
