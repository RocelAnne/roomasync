import 'package:flutter/material.dart';
import '../data/app_data.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  final TextEditingController teacherController = TextEditingController();

  String selectedRoom = "Lab 1";
  String selectedDepartment = "IT Department";
  String selectedTimeSlot = "Morning";
  String startTime = "7:00 AM";
  String endTime = "11:00 AM";
  String selectedEquipment = "Projector";

  // ✅ ADDED: DAY
  String selectedDay = "Monday";

  Future<void> pickTime(bool isStart) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        final formatted = picked.format(context);

        if (isStart) {
          startTime = formatted;
        } else {
          endTime = formatted;
        }
      });
    }
  }

  void submitRoom() {
    if (teacherController.text.isEmpty) return;

    AppData.rooms.add({
      "teacher": teacherController.text,
      "room": selectedRoom,
      "department": selectedDepartment,
      "timeSlot": selectedTimeSlot,
      "startTime": startTime,
      "endTime": endTime,
      "equipment": selectedEquipment,

      // ✅ ADDED
      "day": selectedDay,
    });

    teacherController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Room Management",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: teacherController,
              decoration: const InputDecoration(
                labelText: "Teacher Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const Text("Select Room"),
            DropdownButton<String>(
              value: selectedRoom,
              items: const [
                DropdownMenuItem(value: "Lab 1", child: Text("Lab 1")),
                DropdownMenuItem(value: "Lab 2", child: Text("Lab 2")),
                DropdownMenuItem(value: "Lab 3", child: Text("Lab 3")),
                DropdownMenuItem(value: "Lab 4", child: Text("Lab 4")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedRoom = value!;
                });
              },
            ),

            const Text("Department"),
            DropdownButton<String>(
              value: selectedDepartment,
              items: const [
                DropdownMenuItem(value: "IT Department", child: Text("IT Department")),
                DropdownMenuItem(value: "Engineering", child: Text("Engineering")),
                DropdownMenuItem(value: "Education", child: Text("Education")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedDepartment = value!;
                });
              },
            ),

            // ✅ ADDED: DAY SELECTOR
            const Text("Day"),
            DropdownButton<String>(
              value: selectedDay,
              items: const [
                DropdownMenuItem(value: "Monday", child: Text("Monday")),
                DropdownMenuItem(value: "Tuesday", child: Text("Tuesday")),
                DropdownMenuItem(value: "Wednesday", child: Text("Wednesday")),
                DropdownMenuItem(value: "Thursday", child: Text("Thursday")),
                DropdownMenuItem(value: "Friday", child: Text("Friday")),
                DropdownMenuItem(value: "Saturday", child: Text("Saturday")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedDay = value!;
                });
              },
            ),

            const Text("Time Slot"),
            DropdownButton<String>(
              value: selectedTimeSlot,
              items: const [
                DropdownMenuItem(value: "Morning", child: Text("Morning")),
                DropdownMenuItem(value: "Afternoon", child: Text("Afternoon")),
                DropdownMenuItem(value: "Night", child: Text("Night")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedTimeSlot = value!;
                });
              },
            ),

            Row(
              children: [
                Text("Start: $startTime"),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => pickTime(true),
                  child: const Text("Pick Start"),
                ),
              ],
            ),

            Row(
              children: [
                Text("End: $endTime"),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => pickTime(false),
                  child: const Text("Pick End"),
                ),
              ],
            ),

            const Text("Equipment"),
            DropdownButton<String>(
              value: selectedEquipment,
              items: const [
                DropdownMenuItem(value: "Projector", child: Text("Projector")),
                DropdownMenuItem(value: "PC", child: Text("PC")),
                DropdownMenuItem(value: "TV", child: Text("TV")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedEquipment = value!;
                });
              },
            ),

            ElevatedButton(
              onPressed: submitRoom,
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}