import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final Function(int) onSelect;

  const Sidebar({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Colors.grey.shade200,

      child: Column(
        children: [
          //////////////////////////////////////////////////
          // ORIGINAL HEADER
          //////////////////////////////////////////////////
          SizedBox(height: 30),

          Icon(Icons.school, size: 40),

          SizedBox(height: 10),

          Text("Room Scheduler"),

          Divider(),

          //////////////////////////////////////////////////
          // ORIGINAL MENU
          //////////////////////////////////////////////////
          ListTile(
            leading: Icon(Icons.dashboard),

            title: Text("Dashboard"),

            onTap: () => onSelect(0),
          ),

          ListTile(
            leading: Icon(Icons.schedule),

            title: Text("Schedule"),

            onTap: () => onSelect(1),
          ),

          ListTile(
            leading: Icon(Icons.meeting_room),

            title: Text("Rooms"),

            onTap: () => onSelect(2),
          ),

          ListTile(
            leading: Icon(Icons.admin_panel_settings),

            title: Text("Admin"),

            onTap: () => onSelect(3),
          ),

          //////////////////////////////////////////////////
          // ADDED MODULES
          //////////////////////////////////////////////////
          ListTile(
            leading: Icon(Icons.warning),

            title: Text("Conflicts"),

            onTap: () => onSelect(4),
          ),

          ListTile(
            leading: Icon(Icons.people),

            title: Text("Faculty Load"),

            onTap: () => onSelect(5),
          ),

          ListTile(
            leading: Icon(Icons.bar_chart),

            title: Text("Reports"),

            onTap: () => onSelect(6),
          ),

          Divider(),

          //////////////////////////////////////////////////
          // ADDED REAL-TIME STATUS
          //////////////////////////////////////////////////
          Padding(
            padding: EdgeInsets.all(12),

            child: Column(
              children: [
                Text(
                  'System Status',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 15),

                statusTile('Rooms Available', '28'),

                statusTile('Conflicts', '0'),

                statusTile('Schedule Time', '<5 mins'),
              ],
            ),
          ),

          Spacer(),

          //////////////////////////////////////////////////
          // ADDED FOOTER ACTIONS
          //////////////////////////////////////////////////
          ListTile(
            leading: Icon(Icons.settings),

            title: Text("Settings"),

            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.logout),

            title: Text("Logout"),

            onTap: () {},
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////
  // ADDED STATUS TILE
  //////////////////////////////////////////////////

  Widget statusTile(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 12)),

          Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
