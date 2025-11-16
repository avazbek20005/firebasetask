import 'package:flutter/material.dart';


class CustomButton extends StatefulWidget {
final String text;
final VoidCallback onPressed;
final bool loading;


const CustomButton({required this.text, required this.onPressed, this.loading = false});


@override
_CustomButtonState createState() => _CustomButtonState();
}


class _CustomButtonState extends State<CustomButton> {
double scale = 1.0;


@override
Widget build(BuildContext context) {
return GestureDetector(
onTapDown: (_) => setState(() => scale = 0.95),
onTapUp: (_) => setState(() => scale = 1.0),
onTap: widget.loading ? null : widget.onPressed,
child: AnimatedScale(
scale: scale,
duration: Duration(milliseconds: 120),
child: Container(
padding: EdgeInsets.symmetric(vertical: 16),
decoration: BoxDecoration(
color: Colors.blue,
borderRadius: BorderRadius.circular(12),
),
child: Center(
child: widget.loading
? CircularProgressIndicator(color: Colors.white)
: Text(widget.text, style: TextStyle(color: Colors.white, fontSize: 18)),
),
),
),
);
}
}