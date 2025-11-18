import 'package:flutter/material.dart';
import 'top_icon.dart';

class Music extends StatefulWidget{
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music>{

  int minute = 0;
  int second = 0;
  int totalSecond = 0;
  int endMinute = 4;
  int endSecond = 0;
  int endTotalSecond = 0;
  bool isPlaying = false;
  bool favorite = false;


  void _replay(){
    totalSecond =  (minute * 60) + second;
    totalSecond = totalSecond - 10;
    if(totalSecond < 0) totalSecond = 0;
    setState(() {
      minute = totalSecond ~/ 60;
      second = totalSecond % 60;
    });
  }

  void _forward(){
    endTotalSecond =  (endMinute * 60) + endSecond;
    totalSecond =  (minute * 60) + second;
    totalSecond = totalSecond + 10;
    if(totalSecond > endTotalSecond) totalSecond = endTotalSecond;
    setState(() {
      minute = totalSecond ~/ 60;
      second = totalSecond % 60;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Images/music V2.png'),
            fit: BoxFit.cover
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopIconButon(
                    bgColor: Colors.white,
                    icon: IconButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 25,
                        )
                    )
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TopIconButon(
                        bgColor: Colors.black54,
                        icon: IconButton(
                            onPressed: (){
                              setState(() {
                                favorite = !favorite;
                              });
                            },
                            icon: Icon(
                              favorite ? Icons.favorite : Icons.favorite_border,
                              color: Colors.white,
                              size: 25,
                            )
                        )
                    ),
                    SizedBox(width: 10,),
                    TopIconButon(
                        bgColor: Colors.black54,
                        icon: IconButton(
                            onPressed: (){},
                            icon: Icon(
                              Icons.download,
                              color: Colors.white,
                              size: 25,
                            )
                        )
                    ),
                  ],
                )
              ],
            ),
            Column(
              children: [
                Text(
                  'Focus Attentation',
                  style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Colors.black
                  ),
                ),
                Text(
                  '45 MIN • SLEEP MUSIC',
                  style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF98A1BD)
                  ),
                ),
                SizedBox(height: 50,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: (){
                        _replay();
                      },
                      icon: Icon(Icons.replay_10, color: Colors.black, size: 30,)
                    ),
                    ElevatedButton(
                      onPressed: (){
                        setState(() {
                          isPlaying = !isPlaying;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          width: 5,
                          color: Colors.black54
                        ),
                        padding: EdgeInsets.all(15)
                      ),
                      child: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                        color: Color(0xFF3F414E),
                        size: 40,
                      )
                    ),
                    IconButton(
                        onPressed: (){
                          _forward();
                        },
                        icon: Icon(Icons.forward_10, color: Colors.black, size: 30,)
                    ),
                  ],
                ),
                SizedBox(height: 30,),
                Divider(
                  thickness: 2,
                  color: Color(0xFF47557E),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        '${minute.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black
                      ),
                    ),
                    Text(
                      '${endMinute.toString().padLeft(2, '0')}:${endSecond.toString().padLeft(2, '0')}',
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.black
                      ),
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}