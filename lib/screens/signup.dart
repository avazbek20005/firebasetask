import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';


class SignupScreen extends StatefulWidget {
@override
_SignupScreenState createState() => _SignupScreenState();
}


class _SignupScreenState extends State<SignupScreen> {
final _email = TextEditingController();
final _password = TextEditingController();
final _confirm = TextEditingController();
bool loading = false;


void register() async {
if (_password.text != _confirm.text) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Passwords do not match")));
return;
}


setState(() => loading = true);


try {
await FirebaseAuth.instance.createUserWithEmailAndPassword(
email: _email.text.trim(),
password: _password.text.trim(),
);


Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
}


setState(() => loading = false);
}


@override
Widget build(BuildContext context) {
return Scaffold(
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text("Register", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
SizedBox(height: 20),
TextField(controller: _email, decoration: InputDecoration(labelText: "Email")),
TextField(controller: _password, decoration: InputDecoration(labelText: "Password"), obscureText: true),
TextField(controller: _confirm, decoration: InputDecoration(labelText: "Confirm Password"), obscureText: true),
SizedBox(height: 20),
CustomButton(text: "Register", onPressed: register, loading: loading),
],
),
),
);
}
}