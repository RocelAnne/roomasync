import 'package:flutter/material.dart';
import '../services/scheduler_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List schedule;

  @override
  void initState() {
    super.initState();

    final scheduler = SchedulerService();

    schedule = scheduler.generateSchedule(
      [
        {'id': 1, 'name': 'Mr. Smith', 'expertise': 'Math'},

        {'id': 2, 'name': 'Ms. Jane', 'expertise': 'Science'},
      ],

      [
        {'id': 1, 'name': 'Room A', 'equipment': 'projector'},

        {'id': 2, 'name': 'Lab 1', 'equipment': 'lab'},
      ],

      [
        {'id': 1, 'name': 'Math', 'type': 'lecture'},

        {'id': 2, 'name': 'Science', 'type': 'lab'},
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard'), centerTitle: true),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('RoomSync Menu', style: TextStyle(fontSize: 24)),
            ),

            menuTile(Icons.dashboard, 'Dashboard'),

            menuTile(Icons.meeting_room, 'Rooms'),

            menuTile(Icons.people, 'Teachers'),

            menuTile(Icons.schedule, 'Scheduling'),

            menuTile(Icons.warning, 'Conflicts'),

            menuTile(Icons.bar_chart, 'Reports'),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //////////////////////////////////////////////////
              // ORIGINAL TITLE
              //////////////////////////////////////////////////
              const Text(
                "Dashboard",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 25),

              //////////////////////////////////////////////////
              // DASHBOARD STATS
              //////////////////////////////////////////////////
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,

                children: [
                  statCard('Available Rooms', '28', Icons.meeting_room),

                  statCard('Scheduled Classes', '312', Icons.calendar_month),

                  statCard('Conflicts', '0', Icons.warning),

                  statCard('Faculty Load', '93%', Icons.people),
                ],
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // QUICK ACTIONS
              //////////////////////////////////////////////////
              actionButton('Generate Semester Schedule', Icons.schedule),

              actionButton('Detect Conflicts', Icons.warning),

              actionButton('Export PDF / CSV', Icons.download),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // ROOM AVAILABILITY
              //////////////////////////////////////////////////
              Text(
                'Live Room Availability',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              roomCard('Room A', 'Available'),

              roomCard('Lab 1', 'Occupied'),

              roomCard('Room B', 'Available'),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // ORIGINAL GENERATED SCHEDULE
              //////////////////////////////////////////////////
              const Text(
                "Generated Schedule",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: schedule.length,

                itemBuilder: (context, index) {
                  final s = schedule[index];

                  return Card(
                    child: ListTile(
                      title: Text(s['subject']),

                      subtitle: Text(
                        "Teacher: ${s['teacher']} | Room: ${s['room']} | Time: ${s['time']}",
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // METRICS
              //////////////////////////////////////////////////
              Card(
                child: Padding(
                  padding: EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Text(
                        'Scheduling Metrics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      metricRow('Generation Time', '< 5 Minutes'),

                      metricRow('Conflict Rate', '0'),

                      metricRow('Room Utilization', '95%'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //////////////////////////////////////////////////
  // MENU TILE
  //////////////////////////////////////////////////

  Widget menuTile(IconData icon, String title) {
    return ListTile(leading: Icon(icon), title: Text(title));
  }

  //////////////////////////////////////////////////
  // STAT CARD
  //////////////////////////////////////////////////

  Widget statCard(String title, String value, IconData icon) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////
  // ACTION BUTTON
  //////////////////////////////////////////////////

  Widget actionButton(String text, IconData icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(icon),
          label: Text(text),
        ),
      ),
    );
  }

  //////////////////////////////////////////////////
  // ROOM CARD
  //////////////////////////////////////////////////

  Widget roomCard(String room, String status) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.meeting_room),
        title: Text(room),
        trailing: Text(status),
      ),
    );
  }

  //////////////////////////////////////////////////
  // METRIC ROW
  //////////////////////////////////////////////////

  Widget metricRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label), Text(value)],
      ),
    );
  }
}
