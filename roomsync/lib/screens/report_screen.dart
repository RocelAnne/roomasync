import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  Widget tile(text) {
    return Card(
      child: ListTile(title: Text(text), trailing: Icon(Icons.download)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Exports & Reports'), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                'Reports Dashboard',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              //////////////////////////////////////////////////
              // REPORT STATS
              //////////////////////////////////////////////////
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,

                children: [
                  statCard('Generated', '52', Icons.description),

                  statCard('PDF Exports', '31', Icons.picture_as_pdf),

                  statCard('CSV Files', '14', Icons.table_chart),

                  statCard('Conflicts', '0', Icons.check_circle),
                ],
              ),

              SizedBox(height: 30),

              Text(
                'Available Reports',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              tile('Teacher Load PDF'),

              tile('CSV Room Schedule'),

              tile('Conflict Report'),

              tile('Semester Schedule PDF'),

              tile('Room Utilization Report'),

              SizedBox(height: 30),

              actionButton('Export Full Semester PDF', Icons.picture_as_pdf),

              actionButton('Download CSV Schedule', Icons.table_chart),

              actionButton('Generate Faculty Load', Icons.people),

              SizedBox(height: 30),

              Text(
                'Recent Reports',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              reportCard('Faculty Load Report', 'Generated Today'),

              reportCard('Room Utilization PDF', 'Yesterday'),

              reportCard('Conflict Summary', '2 days ago'),

              SizedBox(height: 30),

              Card(
                child: Padding(
                  padding: EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Text(
                        'Export Metrics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      metricRow('Export Speed', '<5 sec'),

                      metricRow('Success Rate', '100%'),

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
  // REPORT CARD
  //////////////////////////////////////////////////

  Widget reportCard(String report, String date) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.insert_drive_file),
        title: Text(report),
        subtitle: Text(date),
        trailing: Icon(Icons.download),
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
