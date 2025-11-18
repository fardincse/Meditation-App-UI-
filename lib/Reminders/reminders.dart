import 'package:flutter/material.dart';
import 'package:yoga_app/SignIn SignUp Page/common_method.dart';
import 'package:yoga_app/Home Page/home.dart';
import 'package:flutter/cupertino.dart';

class Reminders extends StatefulWidget {
  const Reminders({super.key});

  @override
  State<Reminders> createState() => _RemindersState();
}

class _RemindersState extends State<Reminders> {
  int selectedHour = 11;
  int selectedMinitue = 30;
  String format = 'AM';
  bool sun = true;
  bool mon = true;
  bool tue = true;
  bool wed = true;
  bool thu = false;
  bool fri = false;
  bool sat = true; 

  Widget dayContainer({required String day, Color? bgColor}) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(width: 1, color: Color(0xFF3F414E)),
      ),
      child: Center(
        child: Text(
          day,
          style: TextStyle(
            color: (bgColor != null) ? Colors.white : Colors.grey,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 30),
              Text(
                'What time would you \nlike to meditate?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                'Any time you can choose but We recommend \nfirst thing in th morning.',
                style: TextStyle(fontSize: 16, color: Color(0xFFA1A4B2)),
              ),
              SizedBox(height: 20),
              Container(
                height: 212,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xFFF5F5F9),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 40,
                        scrollController: FixedExtentScrollController(
                          initialItem: selectedHour - 1
                        ),
                        onSelectedItemChanged: (value) {
                          setState(() {
                            selectedHour = value + 1;
                          });
                        },
                        children: List.generate(12, (index) {
                          return Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xFF263238),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 40,
                        scrollController: FixedExtentScrollController(
                          initialItem: selectedMinitue
                        ),
                        onSelectedItemChanged: (value) {
                          setState(() {
                            selectedMinitue = value + 1;
                          });
                        },
                        children: List.generate(60, (index) {
                          return Center(
                            child: Text(
                              index.toString().padLeft(2, '0'),
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xFF263238),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 40,
                        scrollController: FixedExtentScrollController(
                          initialItem: format == 'AM' ? 0 : 1,
                        ),
                        onSelectedItemChanged: (value) {
                          setState(() {
                            format = value == 0 ? 'AM' : 'PM';
                          });
                        },
                        children: [
                          Center(
                            child: Text(
                              'AM',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xFF263238),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              'PM',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xFF263238),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Text(
                'Which day would you \nlike to meditate?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                'Everyday is best, but we recommend picking \nat least five.',
                style: TextStyle(fontSize: 16, color: Color(0xFFA1A4B2)),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        sun = !sun;
                      });
                    },
                    child: dayContainer(day: 'SU', bgColor: sun ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        mon = !mon;
                      });
                    },
                    child: dayContainer(day: 'M', bgColor: mon ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        tue = !tue;
                      });
                    },
                    child: dayContainer(day: 'T', bgColor: tue ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        wed = !wed;
                      });
                    },
                    child: dayContainer(day: 'W', bgColor: wed ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        thu = !thu;
                      });
                    },
                    child: dayContainer(day: 'TH', bgColor: thu ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        fri = !fri;
                      });
                    },
                    child: dayContainer(day: 'F', bgColor: fri ? Color(0xFF3F414E) : null)),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        sat = !sat;
                      });
                    },
                    child: dayContainer(day: 'S', bgColor: sat ? Color(0xFF3F414E) : null)),
                ],
              ),
              SizedBox(height: 30),
              ElevatedButtonStyle(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                buttonName: 'SAVE',
                buttonColor: Color(0xFF8E97FD),
              ),
              SizedBox(height: 10),
              Center(
                child: TextButtonStyle(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                  buttonNane: 'NO THANKS',
                  textColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
