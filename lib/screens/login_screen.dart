import 'package:flutter/material.dart';
}


class _LoginScreenState extends State<LoginScreen> {
final _email = TextEditingController();
final _password = TextEditingController();
bool isLoading = false;


void login() async {
if (_email.text.isEmpty || _password.text.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fields cannot be empty")));
return;
}


setState(() => isLoading = true);


try {
await FirebaseAuth.instance.signInWithEmailAndPassword(
email: _email.text.trim(),
password: _password.text.trim(),
);


Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (context) => HomeScreen()),
);
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
}


setState(() => isLoading = false);
}


@override
Widget build(BuildContext context) {
return Scaffold(
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text("Login", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
SizedBox(height: 20),
TextField(controller: _email, decoration: InputDecoration(labelText: "Email")),
TextField(controller: _password, decoration: InputDecoration(labelText: "Password"), obscureText: true),
SizedBox(height: 20),
CustomButton(text: "Login", onPressed: login, loading: isLoading),
TextButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResetPasswordScreen())),
child: Text("Forgot Password?"),
),
TextButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen())),
child: Text("Create an account"),
)
],
),
),
);
}
}