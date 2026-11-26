// 🛗 The elevator brain: works in any building
class MyElevator {
  final int lowestFloor;
  final int topFloor;

  int currentFloor = 0;
  bool isDoorOpen = false;
  bool isMoving = false;

  List<int> queue = []; // 🚶🚶🚶 first come, first served

  Function onChange = () {}; // 🔔 the screen puts its setState here

  MyElevator(this.lowestFloor, this.topFloor);

  // 🧍 inside the cabin: someone presses a floor
  void pressInside(int floor) {
    if (floor == currentFloor) {
      print('🙂 We are already on floor $floor');
      return;
    }
    addToQueue(floor);
  }

  // 🛎️ outside: someone on a floor calls the elevator
  void callFrom(int floor) {
    if (floor == currentFloor && isDoorOpen) {
      print('🙂 The door is open, come in');
      return;
    }
    addToQueue(floor);
  }

  void addToQueue(int floor) {
    if (floor < lowestFloor || floor > topFloor) {
      print('⛔ There is no floor $floor');
      return;
    }
    if (queue.contains(floor)) {
      print('⏳ Floor $floor is already in the queue');
      return;
    }
    queue.add(floor);
    print('➕ Floor $floor joins the queue $queue');
    onChange();
    run();
  }

  // 🎬 serve the queue, one trip at a time
  Future<void> run() async {
    if (isMoving) {
      return; // 🛡️ a trip is already running, it will reach the new floor
    }
    isMoving = true;

    while (queue.isNotEmpty) {
      int target = queue.first;

      while (currentFloor < target) {
        await wait(1);
        currentFloor = currentFloor + 1;
        print('⬆️ floor $currentFloor');
        onChange();
      }
      while (currentFloor > target) {
        await wait(1);
        currentFloor = currentFloor - 1;
        print('⬇️ floor $currentFloor');
        onChange();
      }

      queue.removeAt(0);
      print('🔔 Ding! Floor $currentFloor');
      await openDoor(); // 2 seconds to get in or out
      await closeDoor();
    }

    isMoving = false;
    onChange();
  }

  Future<void> openDoor() async {
    if (isDoorOpen) {
      return;
    }
    isDoorOpen = true;
    print('🚪 Door opens');
    onChange();
    await wait(2);
  }

  Future<void> closeDoor() async {
    if (!isDoorOpen) {
      return;
    }
    isDoorOpen = false;
    print('🚪 Door closes');
    onChange();
    await wait(1);
  }

  // ⬆️ ⬇️ where are we going?
  String arrow() {
    if (queue.isEmpty || queue.first == currentFloor) {
      return '⏺️';
    }
    if (queue.first > currentFloor) {
      return '⬆️';
    }
    return '⬇️';
  }

  Future<void> wait(int seconds) => Future.delayed(Duration(seconds: seconds));
}
