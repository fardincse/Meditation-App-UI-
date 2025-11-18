import 'package:flutter/material.dart';
import 'common_method.dart';
import 'sign_in.dart';
import 'sign_up.dart';


class SignInSignUp extends StatelessWidget{
  const SignInSignUp({super.key});

  @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: screenHeight * 0.55,
            padding: EdgeInsets.fromLTRB(20, 20, 20, 50),
            decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/Images/SignInSignUpBG.png'),
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter
                )
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TitleText(
                  textColor: Colors.black,
                ),
                Image.asset('assets/Images/SignInSignUpPage.png',height: screenHeight*0.27, width: screenHeight*0.35,),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0,horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        'We are what we do',
                        textAlign: TextAlign.center,
                        style: boldTextStyle(),
                      ),
                      Text(
                        'Thousand of people are usign silent moon\nfor smalls meditation',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFA1A4B2),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      ElevatedButtonStyle(
                          onPressed: (){
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => SignUp())
                            );
                          },
                          textColor: Colors.black,
                          buttonName: 'SIGN UP',
                          buttonColor: Color(0xFF8E97FD)
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ALREADY HAVE AN ACCOUNT?',
                            style: simpleTextStyle(),
                          ),
                          TextButtonStyle(
                              onPressed: (){
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => SignIn())
                                );
                              },
                              buttonNane: 'LOG IN',
                              textColor: Color(0xFF8E97FD)
                          )
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 2,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  TextStyle boldTextStyle() {
    return TextStyle(
      fontSize: 30,
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );
  }

  TextStyle simpleTextStyle() {
    return TextStyle(
      fontSize: 14,
      color: Colors.grey,
      fontWeight: FontWeight.bold,
    );
  }
  
}