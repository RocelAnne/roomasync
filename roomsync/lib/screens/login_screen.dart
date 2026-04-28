import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo, Colors.blueAccent],
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(30),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  //////////////////////////////////////////////////
                  // ORIGINAL LOGIN UI
                  //////////////////////////////////////////////////
                  Container(
                    padding: EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),

                    child: Icon(Icons.school, size: 100, color: Colors.indigo),
                  ),

                  SizedBox(height: 20),

                  Text(
                    'RoomSync',
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'AI Scheduling Management System',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),

                  SizedBox(height: 40),

                  //////////////////////////////////////////////////
                  // LOGIN FORM CARD
                  //////////////////////////////////////////////////
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Padding(
                      padding: EdgeInsets.all(25),

                      child: Column(
                        children: [
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Username',
                              prefixIcon: Icon(Icons.person),
                              border: OutlineInputBorder(),
                            ),
                          ),

                          SizedBox(height: 20),

                          TextField(
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Icon(Icons.lock),
                              border: OutlineInputBorder(),
                            ),
                          ),

                          SizedBox(height: 20),

                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text('Forgot Password?'),
                            ),
                          ),

                          SizedBox(height: 10),

                          SizedBox(
                            width: double.infinity,
                            height: 50,

                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,

                                  MaterialPageRoute(
                                    builder: (_) => DashboardScreen(),
                                  ),
                                );
                              },

                              child: Text(
                                'LOGIN',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ),

                          SizedBox(height: 15),

                          OutlinedButton(
                            onPressed: () {},
                            child: Text('Register'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  //////////////////////////////////////////////////
                  // QUICK SYSTEM INFO
                  //////////////////////////////////////////////////
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      featureIcon(Icons.meeting_room, 'Rooms'),

                      featureIcon(Icons.schedule, 'Scheduling'),

                      featureIcon(Icons.warning, 'Conflict Check'),
                    ],
                  ),

                  SizedBox(height: 40),

                  //////////////////////////////////////////////////
                  // SYSTEM METRICS
                  //////////////////////////////////////////////////
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),

                      child: Column(
                        children: [
                          Text(
                            'System Highlights',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 15),

                          metricRow('Schedule Time', '<5 mins'),

                          metricRow('Conflict Rate', '0'),

                          metricRow('Accuracy', '100%'),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    '© RoomSync 2026',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //////////////////////////////////////////////////
  // FEATURE ICON
  //////////////////////////////////////////////////

  Widget featureIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 40),
        SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.white)),
      ],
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
