import 'package:flutter/material.dart';
import 'package:yoga_app/Reminders/reminders.dart';

class Topic extends StatelessWidget{
  final Color backgroundColor;
  final String imagePath;
  final String text;
  final Color textColor;

  const Topic({
    super.key,
    required this.backgroundColor,
    required this.imagePath,
    required this.text,
    required this.textColor
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor:backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        )
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Reminders())
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath),
          SizedBox(height: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textColor
            ),
          )
        ],
      ),
    );
  }

}