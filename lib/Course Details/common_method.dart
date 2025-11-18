import 'package:flutter/material.dart';

class TopIconButon extends StatelessWidget{

  final Color bgColor;
  final IconButton icon;
  const TopIconButon({
    super.key,
    required this.bgColor,
    required this.icon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: bgColor
      ),
      child: Center(
        child: icon,
      ),
    );
  }

}

class TextButtonStyle extends StatelessWidget{

  final String buttonNane;
  final VoidCallback? onPressed;

  const TextButtonStyle({
    super.key,
    required this.buttonNane,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child: Text(
          buttonNane,
          style: TextStyle(
              color: Colors.grey,
              fontSize: 16
          ),
        )
    );
  }

}