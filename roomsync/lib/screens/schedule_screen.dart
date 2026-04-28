import 'package:flutter/material.dart';
import '../services/scheduler_service.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List schedules = [];

  @override
  void initState() {
    super.initState();
    generateSchedule();
  }

  //////////////////////////////////////////////////
  // GENERATE SCHEDULE
  //////////////////////////////////////////////////

  void generateSchedule() {
    final scheduler = SchedulerService();

    setState(() {
      schedules = scheduler.generateSchedule(
        [
          {'id': 1, 'name': 'Prof Santos', 'expertise': 'Programming'},

          {'id': 2, 'name': 'Prof Cruz', 'expertise': 'Database'},
        ],

        [
          {'id': 1, 'name': 'Room 101', 'equipment': 'projector'},

          {'id': 2, 'name': 'Lab 1', 'equipment': 'lab'},
        ],

        [
          {'id': 1, 'name': 'Programming', 'type': 'lecture'},

          {'id': 2, 'name': 'Database', 'type': 'lab'},
        ],
      );
    });
  }

  //////////////////////////////////////////////////
  // MOCK EXPORT FUNCTION
  //////////////////////////////////////////////////

  void exportPDF() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('PDF Export Generated')));
  }

  void exportCSV() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('CSV Export Downloaded')));
  }

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text('Schedule Generator'), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Auto Scheduling Dashboard',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              //////////////////////////////////////////////////
              // DASHBOARD CARDS
              //////////////////////////////////////////////////
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,

                children: [
                  statCard('Rooms', '12', Icons.meeting_room),

                  statCard('Faculty', '18', Icons.people),

                  statCard('Subjects', '34', Icons.menu_book),

                  statCard('Conflicts', '0', Icons.check_circle),
                ],
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // ACTION BUTTONS
              //////////////////////////////////////////////////
              actionButton(
                'Generate Schedule',
                Icons.schedule,
                generateSchedule,
              ),

              actionButton('Export PDF', Icons.picture_as_pdf, exportPDF),

              actionButton('Export CSV', Icons.table_chart, exportCSV),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // LIVE ROOM STATUS
              //////////////////////////////////////////////////
              Text(
                'Room Availability',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              roomCard('Room 101', 'Available'),

              roomCard('Lab 1', 'Occupied'),

              roomCard('Room 205', 'Available'),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // GENERATED SCHEDULE
              //////////////////////////////////////////////////
              Text(
                'Generated Schedule',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: schedules.length,

                itemBuilder: (c, i) {
                  var s = schedules[i];

                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.schedule),

                      title: Text(s['subject']),

                      subtitle: Text(
                        'Teacher: ${s['teacher']} | Room: ${s['room']} | Time: ${s['time']}',
                      ),

                      trailing: Icon(Icons.check_circle),
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // MATCHING RESULTS
              //////////////////////////////////////////////////
              Text(
                'Teacher-Room Matching',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              matchCard('Programming', 'Prof Santos → Room 101'),

              matchCard('Database', 'Prof Cruz → Lab 1'),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // SUCCESS METRICS
              //////////////////////////////////////////////////
              Card(
                child: Padding(
                  padding: EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Text(
                        'Success Metrics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      metricRow('Generation Time', '<5 Minutes'),

                      metricRow('Conflict Rate', '0'),

                      metricRow('Accuracy', '100%'),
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

  Widget actionButton(String text, IconData icon, VoidCallback press) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),

      child: SizedBox(
        width: double.infinity,

        child: ElevatedButton.icon(
          onPressed: press,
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
  // MATCH CARD
  //////////////////////////////////////////////////

  Widget matchCard(String subject, String assignment) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.school),
        title: Text(subject),
        subtitle: Text(assignment),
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
