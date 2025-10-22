enum Direction { north, east, south, west }

Direction directionChange(Direction curr, String direct) {
  var listDiection = [
    Direction.north,
    Direction.east,
    Direction.south,
    Direction.west,
  ];
  int currentIndex = listDiection.indexOf(curr);
  if (direct == 'R') {
    currentIndex += 1;
    if (currentIndex == 3) {
      currentIndex = 1;
    }
  } else if (direct == 'L') {
    currentIndex -= 1;
    if (currentIndex == -1) {
      currentIndex = 3;
    }
  }
  return listDiection[currentIndex];
}

void main() {
  // Initial position {7, 3} and facing north
  int x = 7;
  int y = 3;
  Direction direction = Direction.north;

  // Example instruction sequence
  const instructions = "RAALAL";

  // Process the instructions and get the final position and direction
  for (var i = 0; i < instructions.length; i++) {
    if (instructions[i] == 'R' || instructions[i] == 'L') {
      direction = directionChange(direction, instructions[i]);
    } else {
      switch (direction) {
        case Direction.north:
          y += 1;
          break;

        case Direction.east:
          x += 1;
          break;

        case Direction.south:
          y -= 1;
          break;

        case Direction.west:
          x - 1;
          break;
      }
    }
  }
  // Print the final position and direction
  print("Final position:  {x:$x , y:$y}");
  print("Facing: " + direction.name);
}
