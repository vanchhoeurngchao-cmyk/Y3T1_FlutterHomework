import 'package:flutter/material.dart';

class Hobbies extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color backgroundColor;

  const Hobbies({
    super.key,
    required this.title,
    required this.icon,
    this.backgroundColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, color: Colors.white, size: 20);
    final titleWidget = Text(title, style: TextStyle(color: Colors.white, fontSize: 20));

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20)
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.all(30),
            child: iconWidget,
          ),
          SizedBox(width: 20),
          titleWidget,
        ],
      ),
    );
  }
}

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.all(20),
              child: Text(
                'My Hobbies',
                style: TextStyle(fontSize: 30, color: Colors.black),
              ),
            ),

            Container(
              padding: EdgeInsets.all(40),
              color: Colors.grey,
              child: Column(
                spacing: 10,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Hobbies(title: 'Travelling', icon: Icons.travel_explore, backgroundColor: Colors.green,),
                  Hobbies(title: 'Skating', icon: Icons.skateboarding_rounded,),
                ],
              ),
            )
          ],
        ),
      ),
    ),
  );
}
