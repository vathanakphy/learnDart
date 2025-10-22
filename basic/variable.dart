var username = "Jonh Doe";
final DOB = "2025-Mar-11";
const macLongAttempt = 10;
String? bio;
void main() {
  print("Name $username");
  print("DOB : $DOB");
  print("Bio : ${bio ?? 'NoBioprovide'}");
  
}
