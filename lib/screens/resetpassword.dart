import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class ResetPasswordScreen extends StatelessWidget {
final _email = TextEditingController();


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text("Reset Password")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextField(controller: _email, decoration: InputDecoration(labelText: "Email")),
SizedBox(height: 20),
ElevatedButton(
onPressed: () async {
await FirebaseAuth.instance.sendPasswordResetEmail(email: _email.text.trim());
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Reset email sent")));
},
child: Text("Send Reset Email"),
)
],
),
),
);
}
}