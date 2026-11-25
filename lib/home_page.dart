import 'package:material_ui/material_ui.dart';
import 'package:silicon_valley_in_egypt/my_elevator.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Widget> _renderButtons({required lowestFloor, required int topFloor, required Function callback}) {
    List<Widget> buttons = [];

    for (int i = lowestFloor; i <= topFloor; i++) {
      buttons.add(
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: ElevatedButton(
            onPressed: () => setState(() {
              callback(i);
            }),
            child: Text('$i', style: TextStyle(fontSize: 18)),
          ),
        ),
      );
    }
    return buttons;
  }

  final elevator = MyElevator(lowestFloor: 0, topFloor: 9);

  @override
  Widget build(BuildContext context) {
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
                  Icon(elevator.isGoingUp ? Icons.arrow_drop_up : Icons.arrow_drop_down, size: 40, color: Colors.white),
                  Text(elevator.currentFloor.toString(), style: TextStyle(fontSize: 25, color: Colors.white)),
                  Text(elevator.queue.toString(), style: TextStyle(fontSize: 25, color: Colors.white)),
                  Text("Door : ${elevator.isDoorOpen ? 'Open' : 'closed'} ", style: TextStyle(fontSize: 25, color: Colors.white)),
                ],
              ),
            ),
            Wrap(
              children: _renderButtons(lowestFloor: elevator.lowestFloor, topFloor: elevator.topFloor, callback: elevator.addToQueue),
            ),
          ],
        ),
      ),
    );
  }
}
