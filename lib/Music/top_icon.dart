import 'package:flutter/material.dart';

class TopIconButon extends StatefulWidget {

  final Color bgColor;
  final IconButton icon;
  const TopIconButon({
    super.key,
    required this.bgColor,
    required this.icon
  });

  @override
  State<TopIconButon> createState() => _TopIconButonState();
}

class _TopIconButonState extends State<TopIconButon>{

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: widget.bgColor
      ),
      child: Center(
        child: widget.icon,
      ),
    );
  }

}