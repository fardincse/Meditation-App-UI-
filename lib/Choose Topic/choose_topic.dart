import 'package:flutter/material.dart';
import 'common_topic.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ChooseTopic extends StatefulWidget {
  ChooseTopic({super.key});

  final List<Map<String, dynamic>> _topic = [
    {
      'bgColor': Color(0xFF808AFF),
      'image': 'assets/Images/Group 6786.png',
      'text': 'Reduce Stress',
      'textColor': Color(0xFFFEF9F3),
    },
    {
      'bgColor': Color(0xFFFA6E5A),
      'image': 'assets/Images/Frame.png',
      'text': 'Improve \nPerformance',
      'textColor': Color(0xFFFEF9F3),
    },
    {
      'bgColor': Color(0xFFFEB18F),
      'image': 'assets/Images/Group (3).png',
      'text': 'Increase \nHappiness',
      'textColor': Colors.black,
    },
    {
      'bgColor': Color(0xFFFFCF86),
      'image': 'assets/Images/Group (2).png',
      'text': 'Reduce \nAnxiety',
      'textColor': Colors.black,
    },
    {
      'bgColor': Color(0xFF6CB28E),
      'image': 'assets/Images/Frame (1).png',
      'text': 'Personal \nGrowth',
      'textColor': Color(0xFFFEF9F3),
    },
    {
      'bgColor': Color(0xFF4E5567),
      'image': 'assets/Images/Group (4).png',
      'text': 'Better Sleep',
      'textColor': Color(0xFFFEF9F3),
    },
    {
      'bgColor': Color(0xFF8E97FD),
      'image': 'assets/Images/Group 24.png',
      'text': 'Reduce Stress',
      'textColor': Colors.black,
    },
    {
      'bgColor': Color(0xFFD9A5B5),
      'image': 'assets/Images/Frame (2).png',
      'text': 'Reduce Stress',
      'textColor': Colors.black,
    },
  ];

  @override
  State<ChooseTopic> createState() => _ChooseTopicState();
}

class _ChooseTopicState extends State<ChooseTopic> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFF2F2F2),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text(
                'What Brings you',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                'to Silent Moon?',
                style: TextStyle(fontSize: 28, color: Colors.black),
              ),
              Text(
                'choose a topic to focus on:',
                style: TextStyle(fontSize: 20, color: Color(0xFFA1A4B2)),
              ),
              MasonryGridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                itemCount: widget._topic.length,
                itemBuilder: (context, index) {
                  final item = widget._topic[index];
                  return SizedBox(
                    height: index.isEven
                        ? screenWidth * .7
                        : screenWidth * .55,
                        width: double.infinity,
                    child: Topic(
                      backgroundColor: item['bgColor'],
                      imagePath: item['image'],
                      text: item['text'],
                      textColor: item['textColor'],
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
