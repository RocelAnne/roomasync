import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard"), centerTitle: true),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text("RoomSync Admin", style: TextStyle(fontSize: 24)),
            ),

            ListTile(leading: Icon(Icons.dashboard), title: Text("Dashboard")),

            ListTile(leading: Icon(Icons.meeting_room), title: Text("Rooms")),

            ListTile(leading: Icon(Icons.people), title: Text("Teachers")),

            ListTile(leading: Icon(Icons.menu_book), title: Text("Subjects")),

            ListTile(
              leading: Icon(Icons.schedule),
              title: Text("Generate Schedule"),
            ),

            ListTile(
              leading: Icon(Icons.warning),
              title: Text("Conflict Detection"),
            ),

            ListTile(leading: Icon(Icons.bar_chart), title: Text("Reports")),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            //////////////////////////////////////////////////
            // ORIGINAL CONTENT (UNCHANGED CONCEPT)
            //////////////////////////////////////////////////
            const Center(
              child: Text(
                "Admin Page",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 30),

            //////////////////////////////////////////////////
            // DASHBOARD STATS
            //////////////////////////////////////////////////
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,

              children: [
                statCard("Available Rooms", "28", Icons.meeting_room),

                statCard("Scheduled Classes", "312", Icons.calendar_month),

                statCard("Conflicts", "0", Icons.warning),

                statCard("Faculty Load", "93%", Icons.people),
              ],
            ),

            SizedBox(height: 30),

            //////////////////////////////////////////////////
            // QUICK ACTION BUTTONS
            //////////////////////////////////////////////////
            actionButton("Generate Semester Schedule", Icons.schedule),

            actionButton("Detect Conflicts", Icons.warning),

            actionButton("Teacher Load Report", Icons.person),

            actionButton("Export PDF / CSV", Icons.download),

            SizedBox(height: 30),

            //////////////////////////////////////////////////
            // REAL-TIME ROOM AVAILABILITY
            //////////////////////////////////////////////////
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Live Room Availability",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 15),

            roomCard("Room 101", "Available"),

            roomCard("Lab 1", "Occupied"),

            roomCard("Room 205", "Available"),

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
                      "Scheduling Metrics",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    metricRow("Schedule Time", "<5 Minutes"),

                    metricRow("Conflict Rate", "0"),

                    metricRow("Room Utilization", "95%"),
                  ],
                ),
              ),
            ),
          ],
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
