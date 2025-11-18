import 'package:flutter/material.dart';
import 'common_method.dart';
import 'package:yoga_app/Music/music.dart';

class CourseDetails extends StatelessWidget {
  final List<Map<String, String>> music = [
    {'name': 'Focus Attention', 'time': '10 MIN'},
    {'name': 'Body Scan', 'time': '2 MIN'},
    {'name': 'Making Happiness ', 'time': '3 MIN'},
  ];

  CourseDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              height: 288,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                image: DecorationImage(
                  image: AssetImage('assets/Images/Mask Group (1).png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TopIconButon(
                    bgColor: Colors.white,
                    icon: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 25,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TopIconButon(
                        bgColor: Colors.black54,
                        icon: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      TopIconButon(
                        bgColor: Colors.black54,
                        icon: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.download,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Happy Morning',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'COURSE \n\nEase the mind into a restful night’s sleep  with \nthese deep, ambient tones.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Color(0xFFA1A4B2),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.favorite,
                            color: Colors.pinkAccent,
                            size: 20,
                          ),
                          Text(
                            '24,234 Favorites',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFFA1A4B2),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.headphones, color: Colors.blue, size: 20),
                          Text(
                            '34,234 Favorites',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFFA1A4B2),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Pick a Narrator',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        TabBar(
                          unselectedLabelStyle: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade400,
                          ),
                          labelStyle: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                          ),
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicatorColor: Colors.blue,
                          indicatorSize: TabBarIndicatorSize.label,
                          dividerColor: Colors.grey,
                          tabs: [
                            Tab(text: 'MALE VOICE'),
                            Tab(text: 'FEMALE VOICE'),
                          ],
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 200,
                          child: TabBarView(
                            children: [
                              ListView.builder(
                                itemCount: music.length,
                                itemBuilder: (context, index) {
                                  final item = music[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => Music()));
                                    },
                                    child: ListTile(
                                      leading: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            height: 40,
                                            width: 40,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.blue,
                                            ),
                                          ),
                                          Icon(
                                            Icons.play_arrow,
                                            color: Colors.white,
                                            size: 25,
                                          ),
                                        ],
                                      ),
                                      title: Text(
                                        item['name']!,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                      subtitle: Text(
                                        item['time']!,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Center(child: Text('Female Voice Content')),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
