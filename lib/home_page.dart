import 'package:material_ui/material_ui.dart';
import 'package:silicon_valley_in_egypt/my_elevator.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {


List<Widget> _renderButtons(int floors, Function callback, BuildContext context) {
    List<Widget> buttons = [];

    for (int i = 0; i <= floors; i++) {
      buttons.add(
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: ElevatedButton(
            onPressed: () => callback(i , context)),
            child: Text('$i', style: TextStyle(fontSize: 18)),
          ),

      );
    }
    return buttons;
  }

  @override
  Widget build(BuildContext context) {

  final elevator = MyElevator();
 
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_drop_up, size: 40, color: Colors.white),
                  Text(elevator.currentFloor.toString(), style: TextStyle(fontSize: 25, color: Colors.white)),
                  const Text('Door: closed', style: TextStyle(fontSize: 25, color: Colors.white)),
                ],
              ),
            ),
            Wrap(children: _renderButtons(elevator.totalFloors, elevator.goToFloor ,  )),
          ],
        ),
      ),
    );
  }
}

