import 'package:flutter/material.dart';
import 'common_method.dart';
import 'package:yoga_app/SignIn SignUp Page/sign_in.dart';

class SignUp extends StatefulWidget {

  const SignUp({super.key,});
  @override
  State<SignUp> createState() => _SingUpState();
}

class _SingUpState extends State<SignUp>{

  bool isChacked = false;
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
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignIn()));
                          },
                          icon: Icon(Icons.arrow_back, size: 24,)
                      )
                  ),
                ),
                SizedBox(height: 30,),
                Center(
                  child: Text(
                    'Create your account ',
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
                    'OR SIGN UP WITH GOOGLE',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Textfromfiled(hintText: 'Username',),
                SizedBox(height: 20,),
                Textfromfiled(hintText: 'E-mail'),
                SizedBox(height: 20,),
                Textfromfiled(hintText: 'Password'),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'i have read the ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey
                              )
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF8E97FD)
                              )
                            )
                          ]
                        )
                    ),
                    Checkbox(
                      value: isChacked,
                      onChanged: (bool? value){
                        setState(() {
                          isChacked = value!;
                        });
                      }
                    )
                  ],
                ),
                ElevatedButtonStyle(
                    onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn())
                      );
                    },
                    buttonName: 'SIGN UP',
                    buttonColor: Color(0xFF8E97FD)
                ),
                SizedBox(height: 30,),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ALREDY HAVE AN ACCOUNT?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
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
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}