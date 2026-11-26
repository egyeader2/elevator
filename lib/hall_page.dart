import 'package:material_ui/material_ui.dart';
import 'package:silicon_valley_in_egypt/cabin_page.dart';
import 'package:silicon_valley_in_egypt/my_elevator.dart';

const TextStyle displayText = TextStyle(fontSize: 22, color: Colors.white);

// 🏢 Outside: the building, one row per floor
class HallPage extends StatefulWidget {
  const HallPage({super.key});

  @override
  State<HallPage> createState() => _HallPageState();
}

class _HallPageState extends State<HallPage> {
  
  final elevator = MyElevator(0, 9);

  @override
  void initState() {
    super.initState();
    elevator.onChange = () => setState(() {}); // 🔔 ring me when you change
  }

  Widget _floorRow(int floor) {
    String here = '';
    if (elevator.queue.contains(floor)) {
      here = '⏳';
    }
    if (elevator.currentFloor == floor) {
      here = '🛗';
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: elevator.currentFloor == floor ? Colors.indigo : Colors.white24,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$floor', style: displayText),
          Text(here, style: displayText),
          ElevatedButton(
            onPressed: () => elevator.callFrom(floor),
            child: const Text('🛎️'),
          ),
        ],
      ),
    );
  }

  List<Widget> _renderFloors() {
    List<Widget> floors = [];

    for (int floor = elevator.topFloor; floor >= elevator.lowestFloor; floor--) {
      floors.add(Expanded(child: _floorRow(floor)));
    }
    return floors;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const Text('🏢 Silicon Valley in Egypt', style: displayText),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text('⏳ ${elevator.queue}', style: displayText)),
                    Text(elevator.isDoorOpen ? '🚪 open' : '🚪 closed', style: displayText),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(child: Column(children: _renderFloors())),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CabinPage(elevator: elevator)),
                  );
                  elevator.onChange = () => setState(() {}); // 🔔 the bell is mine again
                  setState(() {});
                },
                child: const Text('🚪 Enter cabin', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
