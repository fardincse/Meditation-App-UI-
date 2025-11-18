import 'package:flutter/material.dart';

class ListItems extends StatelessWidget{
  const ListItems({
    super.key,
    required this.bgColor,
    required this.icon,
    required this.text,
    this.onTap,
  });

  final Color bgColor;
  final Icon icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(25)
            ),
            child: Center(
              child: icon
            ),
          ),
          SizedBox(height: 5,),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey
            ),
          )
        ],
      ),
    );
  }
}