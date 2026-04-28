import 'package:flutter/material.dart';

class ConflictScreen extends StatelessWidget {
  const ConflictScreen({super.key});

  @override
  Widget build(context) {
    List conflicts = [
      'No double-booked rooms',
      'No faculty overlap',
      'No equipment mismatch',

      // added sample alerts
      'Room 204 possible overlap',
      'Teacher load warning detected',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Conflict Detection'), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            children: [
              //////////////////////////////////////////////////
              // ORIGINAL LIST (ENHANCED)
              //////////////////////////////////////////////////
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: conflicts.length,

                itemBuilder: (c, i) {
                  return Card(
                    elevation: 4,
                    child: ListTile(
                      leading: Icon(
                        i < 3 ? Icons.check_circle : Icons.warning,
                        color: i < 3 ? Colors.green : Colors.orange,
                      ),

                      title: Text(conflicts[i]),

                      trailing: ElevatedButton(
                        onPressed: () {},
                        child: Text('Review'),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // CONFLICT SUMMARY DASHBOARD
              //////////////////////////////////////////////////
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Conflict Summary',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,

                children: [
                  statCard('Active Conflicts', '2', Icons.warning),

                  statCard('Resolved', '15', Icons.check_circle),

                  statCard('Double Booking', '0', Icons.meeting_room),

                  statCard('Teacher Overlap', '1', Icons.people),
                ],
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // AUTO FIX ACTIONS
              //////////////////////////////////////////////////
              actionButton('Auto Resolve Conflicts', Icons.auto_fix_high),

              actionButton('Regenerate Schedule', Icons.schedule),

              actionButton('Export Conflict Report', Icons.download),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // DETECTED CONFLICT DETAILS
              //////////////////////////////////////////////////
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Detected Issues',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 15),

              conflictCard('Room Conflict', 'Room 204 booked twice at 10 AM'),

              conflictCard(
                'Faculty Conflict',
                'Prof Cruz overlapping schedules',
              ),

              conflictCard(
                'Capacity Conflict',
                '50 students assigned to 35-seat room',
              ),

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
                        'Conflict Metrics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      metricRow('Conflict Rate', '0%'),

                      metricRow('Resolution Time', '< 1 Minute'),

                      metricRow('Schedule Accuracy', '100%'),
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
  // CONFLICT CARD
  //////////////////////////////////////////////////

  Widget conflictCard(String title, String details) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.warning),
        title: Text(title),
        subtitle: Text(details),
        trailing: ElevatedButton(onPressed: () {}, child: Text('Fix')),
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
