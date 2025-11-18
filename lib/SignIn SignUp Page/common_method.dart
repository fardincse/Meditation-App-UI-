import 'package:flutter/material.dart';


class TitleText extends StatelessWidget{

  final Color textColor;

  const TitleText({
    super.key,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Silent',
          style: TextStyle(
              fontSize: 16,
              color: textColor,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.4
          ),
        ),
        SizedBox(width: 10,),
        Image.asset('assets/Images/logo.png', height: 30, width: 30,),
        SizedBox(width: 10,),
        Text(
          'Moon',
          style: TextStyle(
              fontSize: 16,
              color: textColor,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.4
          ),
        ),
      ],
    );
  }

}

class ElevatedButtonStyle extends StatelessWidget{
  const ElevatedButtonStyle({
    super.key,
    required this.buttonName,
    required this.buttonColor,
    this.buttonWidth,
    this.imagePath,
    this.onPressed,
    this.textColor
  });

  final String buttonName;
  final Color buttonColor;
  final double? buttonWidth;
  final String? imagePath;
  final VoidCallback? onPressed;
  final Color? textColor;

  TextStyle textStyle(){
    return TextStyle(
      fontSize: 14,
      color: (textColor != null) ? textColor : Colors.white
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 63,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          side: buttonWidth != null ? BorderSide(width: buttonWidth!,color: Colors.grey):BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(38)
          )
        ),
        onPressed: onPressed,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if(imagePath != null)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Image.asset(
                    imagePath!,
                    height: 24,
                    width: 24,
                  ),
                ),
              ),
            Center(
              child: Text(
                buttonName,
                style: textStyle(),
              ),
            )
          ],
        ),
      ),
    );
  }

}

class Textfromfiled extends StatefulWidget {

  final String hintText;

  const Textfromfiled({super.key, required this.hintText,});

  @override
  State<Textfromfiled> createState() => _TextfromfiledState();
}

class _TextfromfiledState extends State<Textfromfiled>{

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xFFF2F3F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none
        ),
        hintText: widget.hintText,
        hintStyle: TextStyle(
          fontSize: 14,
          color: Colors.grey
        ),
      ),
    );
  }
}

class TextButtonStyle extends StatelessWidget{

  final String buttonNane;
  final Color textColor;
  final VoidCallback? onPressed;

  const TextButtonStyle({
    super.key,
    required this.buttonNane,
    required this.textColor,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child: Text(
          buttonNane,
          style: TextStyle(
              color: textColor,
              fontSize: 14
          ),
        )
    );
  }

}

