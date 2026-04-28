import 'package:flutter/material.dart';
import '../data/sample_data.dart';

class FacultyScreen extends StatelessWidget {
  const FacultyScreen({super.key});

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text('Teacher Load Report'), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //////////////////////////////////////////////////
              // ORIGINAL TITLE
              //////////////////////////////////////////////////
              Text(
                'Teacher Load Report',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              //////////////////////////////////////////////////
              // FACULTY SUMMARY DASHBOARD
              //////////////////////////////////////////////////
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.3,

                children: [
                  statCard('Faculty', teachers.length.toString(), Icons.people),

                  statCard('Avg Units', '18', Icons.school),

                  statCard('Overloaded', '1', Icons.warning),

                  statCard('Conflicts', '0', Icons.check_circle),
                ],
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // ACTION BUTTONS
              //////////////////////////////////////////////////
              actionButton('Auto Balance Faculty Load', Icons.auto_fix_high),

              actionButton('Generate Load Report', Icons.bar_chart),

              actionButton('Export PDF / CSV', Icons.download),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // ORIGINAL TEACHERS LIST
              //////////////////////////////////////////////////
              Text(
                'Faculty Assignment',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: teachers.length,

                itemBuilder: (c, i) {
                  var t = teachers[i];

                  return Card(
                    elevation: 4,
                    child: ListTile(
                      leading: Icon(Icons.person),

                      title: Text(t.name),

                      subtitle: Text('Units:${t.units}\n${t.availability}'),

                      trailing: Text(t.expertise),
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              //////////////////////////////////////////////////
              // LOAD ANALYTICS
              //////////////////////////////////////////////////
              Text(
                'Faculty Load Analytics',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 15),

              loadCard('Prof Santos', '21 Units', 'Full Load'),

              loadCard('Prof Cruz', '18 Units', 'Normal'),

              loadCard('Prof Reyes', '15 Units', 'Available'),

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
                        'Performance Metrics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      metricRow('Load Balance', '98%'),

                      metricRow('Conflict Rate', '0%'),

                      metricRow('Utilization', '95%'),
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
  // LOAD CARD
  //////////////////////////////////////////////////

  Widget loadCard(String teacher, String units, String status) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text(teacher),
        subtitle: Text(units),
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
