// ||
// &&
// ==
// !

// ++
// --

// :
// const
// final

// named parameter and positional parameter

class MyElevator {
  final int lowestFloor;
  final int topFloor;

  // internal

  bool isDoorOpen = false;
  bool isMoving = false;
  bool isGoingUp = false;

  List<int> queue = [];

  int currentFloor;

  MyElevator({required this.lowestFloor, required this.topFloor}) : currentFloor = lowestFloor;

  bool weAreAtTheSameFloor(int floor) {
    if (floor == currentFloor) {
      openDoor();
      print('we aleady in this floor');
      return true;
    }
    return false;
  }

  void callFloor(int floor) {
    if (weAreAtTheSameFloor(floor)) return;
    addToQueue(floor);
  }

  Future<void> openDoor() async {
    if (isDoorOpen || isMoving) return;
    print('door is opening...');
    await wait(3);
    isDoorOpen = true;
    print('door is now opened');
  }

  Future<void> closeDoor() async {
    if (!isDoorOpen || isMoving) return;

    print('door is closing...');
    await wait(3);
    isDoorOpen = false;
    print('door is now closed');
  }

  Future<void> doorLoop() async {
    await openDoor();
    await wait(10);
    await closeDoor();
  }

  void addToQueue(int floor) {
    if (weAreAtTheSameFloor(floor)) {
      return;
    } else if (floor < lowestFloor || floor > topFloor) {
      print('this floor is not available');
      return;
    } else if (queue.contains(floor)) {
      print('this floor is already requested');
      return;
    }
    queue.add(floor);
    run();
  }

  Future<void> wait(int seconds) async => await Future.delayed(Duration(seconds: seconds));

  Future<void> run() async {
    while (queue.isNotEmpty) {
      await _goToFloor(queue.first);
      queue.removeAt(0);
    }
  }

  Future<void> _goToFloor(int targetFloor) async {
    await closeDoor();
    isMoving = true;

    if (targetFloor > currentFloor) {
      isGoingUp = true;
      while (currentFloor < targetFloor) {
        print('going to floor ${currentFloor + 1} ');
        await wait(2);
        currentFloor = currentFloor + 1;
        print('we are at floor $currentFloor');
      }
      isMoving = false;
      await doorLoop();
    } else if (targetFloor < currentFloor) {
      isGoingUp = false;
      while (currentFloor > targetFloor) {
        print('going to floor ${currentFloor + 1}');
        await Future.delayed(Duration(seconds: 4));
        currentFloor = currentFloor - 1;
      }
      isMoving = false;
      await doorLoop();
    } else {
      print('we are already on floor $targetFloor');
    }
  }
}
