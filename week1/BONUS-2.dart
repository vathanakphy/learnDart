const openBracket = ['{', '(', '['];
const closeBracket = ['}', ')', ']'];

String isBracketMatch(String text) {
  List<String> stack = [];
  for (int i = 0; i < text.length; i++) {
    var indexOpen = openBracket.indexOf(text[i]);
    if (indexOpen != -1) {
       stack.add(closeBracket[indexOpen]);
    } else if (closeBracket.contains(text[i])) {
      if (stack.isNotEmpty && stack.last == text[i]) {
        stack.removeLast();
      } else {
        return "Not balanced ";
      }
    }
  }
  return stack.isEmpty ? "Balanced" : "Not balanced ";
}

void main() {
  print(isBracketMatch("{what is (42)}? "));
  print(isBracketMatch("[text} "));
  print(isBracketMatch("{[[(a)b]c]d} "));
}
