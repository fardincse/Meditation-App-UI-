import 'package:flutter/material.dart';
import 'common_method.dart';
import 'sign_up.dart';
import 'package:yoga_app/Choose Topic/choose_topic.dart';

class SignIn extends StatelessWidget{
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: EdgeInsets.only(top: 0),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.transparent,
          image: DecorationImage(
            image: AssetImage('assets/Images/Group 6800.png',),
            fit: BoxFit.contain,
            alignment: Alignment.topCenter
          )
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30,),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                    border: BoxBorder.all(width: 1, color: Color(0xFFEBEAEC))
                  ),
                  child: Center(
                    child: IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back, size: 24,)
                    )
                  ),
                ),
                SizedBox(height: 30,),
                Center(
                  child: Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                ),
                SizedBox(height: 30,),
                ElevatedButtonStyle(
                  onPressed: (){},
                  imagePath: 'assets/Images/facebook.png',
                  buttonName: 'CONTINUE WITH FACEBOOK',
                  buttonColor: Color(0xFF7583CA)
                ),
                SizedBox(height: 20,),
                ElevatedButtonStyle(
                  onPressed: (){},
                  imagePath: 'assets/Images/google.png',
                  buttonName: 'CONTINUE WITH GOOGLE',
                  buttonColor: Color(0xFFEBEAEC),
                  buttonWidth: 1,
                  textColor: Colors.black,
                ),
                SizedBox(height: 20,),
                Center(
                  child: Text(
                    'OR LOG IN WITH GOOGLE',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 20,),
                Textfromfiled(hintText: 'Email address',),
                SizedBox(height: 20,),
                Textfromfiled(hintText: 'Password'),
                SizedBox(height: 20,),
                ElevatedButtonStyle(
                  onPressed: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => ChooseTopic())
                    );
                  },
                  buttonName: 'LOG IN',
                  buttonColor: Color(0xFF8E97FD)
                ),
                SizedBox(height: 10,),
                Center(
                  child: TextButtonStyle(
                    buttonNane: 'Forgot Password?',
                    textColor: Colors.black
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'YOU HAVEN\'T ACCOUNT?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButtonStyle(
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignUp())
                          );
                        },
                          buttonNane: 'SIGN UP',
                          textColor: Color(0xFF8E97FD)
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  
}