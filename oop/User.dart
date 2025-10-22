class User {
  String userName;
  String _password;
  int year;

  // User(this.userName, this._password, this.year);
  User._internal(this.userName, this._password, this.year);

  factory User(String username, String password, int year) {
    if (username.length < 8 || password.length < 8 || year < 0) {
      throw ArgumentError("Invalid Argument");
    }
     return User._internal(username, password, year);
  }

  bool login(String username, String password) {
    if (this.userName == username) {
      if (this._password == password) {
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  @override
  String toString() {
    return 'Name : $userName Year : $year';
  }
}

// class Student extends User {
//   String major;
//   Student(String username, String password, int year, String this.major)
//     : super(username, password, year);
//   @override
//   String toString() {
//     return super.toString() + 'Major in $major';
//   }
// }
