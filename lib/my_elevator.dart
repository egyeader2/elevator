// ||
// !
// const
// final



class MyElevator {


  final int totalFloors = 20;

  int currentFloor = 0;

  bool isDoorOpen = false;

  MyElevator();

  // void function switchDoor(){
    
  // }
  

  // void function waitForPerson(){

  // }



  void goToFloor(int targetFloor) {
    if (targetFloor > currentFloor) {
      while (currentFloor < targetFloor) {
        print('current floor is $currentFloor');
        currentFloor = currentFloor + 1;
        print('going to floor $currentFloor ');
      }
    } else if (targetFloor < currentFloor) {
      // currentFloor--;
      while (currentFloor > targetFloor) {
        print('current floor is $currentFloor');
        currentFloor = currentFloor - 1;
        print('going to floor $currentFloor');
      }
    } else {
      print('we are already on floor $targetFloor');
    }
  }
}
