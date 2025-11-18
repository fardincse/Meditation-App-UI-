import 'package:flutter/material.dart';
import 'package:yoga_app/Course Details/course_details.dart';

class GetStart extends StatelessWidget{
  final Color bgColor;
  final Color textColor;
  final String imagePath;
  final String text;
  final String subtext;
  final Color buttonColor;
  final Color buttonTextColor;

  const GetStart({
    super.key,
    required this.bgColor,
    required this.textColor,
    required this.imagePath,
    required this.text,
    required this.subtext,
    required this.buttonColor,
    required this.buttonTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        image: DecorationImage(image: AssetImage(imagePath),alignment: Alignment.topRight),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50,),
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textColor
            ),
          ),
          Text(
            subtext,
            style: TextStyle(
                fontSize: 11,
                color: textColor
            ),
          ),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '3-10 MIN',
                style: TextStyle(
                  fontSize: 11,
                  color: textColor
                )
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5)
                ),
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CourseDetails())
                  );
                },
                child: Text(
                  'START',
                  style: TextStyle(
                    fontSize: 12,
                    color: buttonTextColor
                  ),
                )
              )
            ],
          )
        ],
      ),
    );
  }
}

class Topic extends StatelessWidget{
  final Color backgroundColor;
  final String imagePath;
  final String text;

  const Topic({
    super.key,
    required this.backgroundColor,
    required this.imagePath,
    required this.text,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
            ),
          padding: EdgeInsets.zero,
          shadowColor: null,
        ),
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CourseDetails())
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 113.5,
              width: 162,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(image: AssetImage(imagePath))
              ),
            ),
            SizedBox(height: 5),
            Text(
              text,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black
              ),
            ),
            Text(
              'MEDITATION • 3-10 MIN',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFFA1A4B2)
              ),
            )
          ],
        ),
      ),
    );
  }
}

class NaviItem extends StatelessWidget{
  final Icon icon;
  final String text;

  const NaviItem({
    super.key,
    required this.icon,
    required this.text,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
          ),
          padding: EdgeInsets.zero,
          shadowColor: null,
        ),
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CourseDetails())
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: icon,
              ),
            ),
            Text(
              text,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey
              ),
            ),
          ],
        ),
      ),
    );
  }
}