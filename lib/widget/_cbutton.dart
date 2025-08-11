import 'package:flutter/material.dart';

class cButton extends StatelessWidget {
  final String text;
  final Color? color;
  final Color ? textcolor;
  final VoidCallback onClick;
  final Size ? fixedSize;


  const cButton({
    Key? key,
    required this.text,
    this.color,
    this.textcolor,
    required this.onClick,
    this.fixedSize
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Color(0xFF3a3a3c),
        foregroundColor: textcolor ?? Colors.white,
        fixedSize: fixedSize ?? Size(70, 70),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        padding: EdgeInsets.zero,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}
