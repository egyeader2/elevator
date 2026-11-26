import 'package:material_ui/material_ui.dart';
import 'package:silicon_valley_in_egypt/my_elevator.dart';

const TextStyle cabinText = TextStyle(fontSize: 25, color: Colors.white);

// 🛗 Inside: the keypad
class CabinPage extends StatefulWidget {
  const CabinPage({super.key, required this.elevator});

  final MyElevator elevator;

  @override
  State<CabinPage> createState() => _CabinPageState();
}

class _CabinPageState extends State<CabinPage> {
  @override
  void initState() {
    super.initState();
    widget.elevator.onChange = () => setState(() {}); // 🔔 now ring me
  }

  List<Widget> _renderButtons(MyElevator elevator) {
    List<Widget> buttons = [];

    for (int i = elevator.topFloor; i >= elevator.lowestFloor; i--) {
      buttons.add(
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(22),
              backgroundColor: elevator.queue.contains(i) ? Colors.amber : Colors.white,
            ),
            onPressed: () => elevator.pressInside(i),
            child: Text('$i', style: const TextStyle(fontSize: 22)),
          ),
        ),
      );
    }
    return buttons;
  }

  @override
  Widget build(BuildContext context) {
    final elevator = widget.elevator;

    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(elevator.arrow(), style: cabinText),
                    Text('${elevator.currentFloor}', style: const TextStyle(fontSize: 50, color: Colors.amber)),
                    Text(elevator.isDoorOpen ? '🚪 open' : '🚪 closed', style: cabinText),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Center(
                  child: Wrap(alignment: WrapAlignment.center, children: _renderButtons(elevator)),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('🚶 Step out', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
