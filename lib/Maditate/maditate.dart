import 'package:flutter/material.dart';
import 'common.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:yoga_app/Home Page/home.dart';
import 'package:yoga_app/Music/music.dart';

class Maditate extends StatefulWidget{
  Maditate({super.key});

  final List<Map<String, dynamic>> _lisiItem = [
    {
      'color' : Color(0xFF8E97FD),
      'icon' : Icon(Icons.grid_view, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'All',
      'onTap' : (){}
    },
    {
      'color' : Color(0xFF586894),
      'icon' : Icon(Icons.favorite_border, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'My',
      'onTap' : (){}
    },
    {
      'color' : Color(0xFF586894),
      'icon' : Icon(Icons.face_outlined, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'Anxious',
      'onTap' : (){}
    },
    {
      'color' : Color(0xFF586894),
      'icon' : Icon(Icons.nights_stay_outlined, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'Sleep',
      'onTap' : (){}
    },
    {
      'color' : Color(0xFF586894),
      'icon' : Icon(Icons.child_care_outlined, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'Kids',
      'onTap' : (){}
    },
    {
      'color' : Color(0xFF586894),
      'icon' : Icon(Icons.add_alert_outlined, color: Color(0xFFE6E7F2), size: 25,),
      'text' : 'Alert',
      'onTap' : (){}
    },
  ];

  final List<Map<String, dynamic>> _gridItem = [
    {
      'image' : 'assets/Images/Mask Group (3).png',
      'text' : '7 Days of Clam'
    },
    {
      'image' : 'assets/Images/Group (7).png',
      'text' : 'Anxiet Release'
    },
    {
      'image' : 'assets/Images/Mask Group (4).png',
      'text' : '7 Days of Clam'
    },
    {
      'image' : 'assets/Images/Group (8).png',
      'text' : 'Anxiet Release'
    },
    {
      'image' : 'assets/Images/Mask Group (3).png',
      'text' : '7 Days of Clam'
    },
    {
      'image' : 'assets/Images/Group (7).png',
      'text' : 'Anxiet Release'
    },
    {
      'image' : 'assets/Images/Mask Group (4).png',
      'text' : '7 Days of Clam'
    },
    {
      'image' : 'assets/Images/Group (8).png',
      'text' : 'Anxiet Release'
    },
  ];
  @override
  State<Maditate> createState() => _MaditateState();

}

class _MaditateState extends State<Maditate>{
  int selectedIndex = 2;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50,),
              Text(
                'Meditate',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                'we can learn how to recognize when our minds are doing their normal everyday acrobatics.',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Colors.grey[700]
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10,),
              SizedBox(
                height: 110,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget._lisiItem.length,
                    itemBuilder: (context, index){
                      final item = widget._lisiItem[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListItems(
                          bgColor: item['color'],
                          icon: item['icon'],
                          text: item['text'],
                        ),
                      );
                    }
                ),
              ),
              Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF333242),
                      image: DecorationImage(image: AssetImage('assets/Images/Mask Group (2).png')),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily Calm',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white
                            ),
                          ),
                          Text(
                            'APR 30 •PAUSE PRACTICE',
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
              MasonryGridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  itemCount: widget._gridItem.length,
                  itemBuilder: (context, index) {
                    final item = widget._gridItem[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Music()));
                      },
                      child: Container(
                        height: index.isEven
                            ? screenWidth * .55
                            : screenWidth * .48,
                            width: double.infinity,
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(image: AssetImage(item['image']), fit: BoxFit.cover)
                            ),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Text(
                            item['text'],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white
                            ),
                            textAlign: TextAlign.end,
                          ),
                        )
                      ),
                    );
                  },
                ),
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
    if(selectedIndex == 0){
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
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