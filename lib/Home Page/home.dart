import 'package:flutter/material.dart';
import 'package:yoga_app/SignIn SignUp Page/common_method.dart';
import 'home_method.dart';
import 'package:yoga_app/Maditate/maditate.dart';
import 'package:yoga_app/Course Details/course_details.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> _items = [
    {
      'Image' : 'assets/Images/Mask Group.png',
      'bgColor' : Color(0xFFAFDBC5),
      'text' : 'Focus'
    },
    {
      'Image' : 'assets/Images/Group 24.png',
      'bgColor' : Colors.transparent,
      'text' : 'Focus'
    },
    {
      'Image' : 'assets/Images/Mask Group.png',
      'bgColor' : Color(0xFFFCF5EB),
      'text' : 'Focus'
    },
    {
      'Image' : 'assets/Images/Group 24.png',
      'bgColor' : Colors.transparent,
      'text' : 'Focus'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.fromLTRB(20, 50, 20, 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(textColor: Colors.black),
              SizedBox(height: 40,),
              Text(
                'Good Morning, Afsar',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black
                ),
              ),
              Text(
                'We Wish you have a good day',
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFA1A4B2)
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => CourseDetails()));},
                      child: GetStart(
                        bgColor: Color(0xFF8E97FD),
                        textColor: Color(0xFF3F414E),
                        imagePath: 'assets/Images/Group (5).png',
                        text: 'Basic',
                        subtext: 'Cource',
                        buttonColor: Color(0xFFEBEAEC),
                        buttonTextColor: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: GetStart(
                      bgColor: Color(0xFFFFC97E),
                      textColor: Color(0xFF3F414E),
                      imagePath: 'assets/Images/Group (6).png',
                      text: 'Relaxation',
                      subtext: 'Music',
                      buttonColor: Color(0xFF3F414E),
                      buttonTextColor: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF333242),
                    image: DecorationImage(image: AssetImage('assets/Images/Mask Group (5).png')),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Thought',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                          ),
                        ),
                        Text(
                          'MEDITATION',
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.white
                          ),
                        )
                      ],
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50)
                      ),
                      child: Center(
                        child: Icon(Icons.play_arrow_rounded, color: Color(0xFF3F414E), size: 25,),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Text(
                'Recommended for you',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: Colors.black
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.only(bottom: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: _items.length,
                  itemBuilder: (context, index){
                    final item = _items[index];
                    return Topic(
                      backgroundColor: item['bgColor'],
                      imagePath: item['Image'],
                      text: item['text']
                    );
                  }
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
  currentIndex: selectedIndex,
  onTap: (index) {
    setState(() {
      selectedIndex = index;
    });
    if(selectedIndex == 2){
      Navigator.push(context, MaterialPageRoute(builder: (context) => Maditate()));
    }
  },
  selectedItemColor: Colors.blue[800],
  unselectedItemColor: Colors.grey,
  backgroundColor: Colors.white,

  items: [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_filled, size: 25),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.dark_mode_outlined, size: 25),
      label: 'Sleep',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.water_drop_outlined, size: 25),
      label: 'Meditate',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.music_note_outlined, size: 25),
      label: 'Music',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_2_outlined, size: 25),
      label: 'Afsar',
    ),
  ],
),

      );
  }
}