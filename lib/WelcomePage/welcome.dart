import 'package:flutter/material.dart';
import 'package:yoga_app/SignIn SignUp Page/common_method.dart';
import 'package:yoga_app/SignIn SignUp Page/signin_signup.dart';

class WelcomePage extends StatelessWidget{
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Images/Mask Group (3).png'),
            fit: BoxFit.cover
          )
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 70),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TitleText(textColor: Colors.white),
              Column(
                children: [
                  Text(
                    'Hi Afsar, Welcome',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFECCC)
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'to Silent Moon',
                    style: TextStyle(
                        fontSize: 30,
                        color: Color(0xFFFFECCC)
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Explore the app, Find some peace of mind to\nprepare for meditation.',
                    style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFFFECCC)
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Image.asset('assets/Images/Group (1).png', height: screenHeight*0.28, width: screenHeight*0.48,),
              ElevatedButtonStyle(
                onPressed: (){
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignInSignUp())
                  );
                },
                buttonName: 'GET STARTED',
                buttonColor: Colors.white,
                textColor: Colors.black,
              ),

            ],
          ),
        ),
      ),
    );
  }
  
}