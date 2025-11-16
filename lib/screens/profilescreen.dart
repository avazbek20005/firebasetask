import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class ProfileScreen extends StatelessWidget {
final _name = TextEditingController();
final _photo = TextEditingController();


@override
Widget build(BuildContext context) {
final user = FirebaseAuth.instance.currentUser;


return Scaffold(
appBar: AppBar(title: Text("Edit Profile")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextField(controller: _name, decoration: InputDecoration(labelText: "Display Name")),
TextField(controller: _photo, decoration: InputDecoration(labelText: "Photo URL")),
SizedBox(height: 20),
ElevatedButton(
onPressed: () async {
await user!.updateDisplayName(_name.text);
await user.updatePhotoURL(_photo.text);


ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Profile updated")));
},
child: Text("Save"),
)
],
),
),
);
}
}