import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
import 'profile_screen.dart';


class HomeScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
final user = FirebaseAuth.instance.currentUser;


return Scaffold(
appBar: AppBar(title: Text("Home")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text("Hello, ${user!.email}!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
SizedBox(height: 20),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen())),
child: Text("Edit Profile"),
),
ElevatedButton(
onPressed: () async {
await FirebaseAuth.instance.signOut();
Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
},
child: Text("Logout"),
),
],
),
),
);
}
}