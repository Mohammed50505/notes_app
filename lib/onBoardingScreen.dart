import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/HomeScreenEmpty.dart';

class Onboardingscreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton:FloatingActionButton(onPressed: (){},child: Icon(Icons.arrow_forward),),
      backgroundColor: Colors.white,
      body:SafeArea(child:
      
       Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 30,
        ), // مسافة من اليمين واليسار
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage("images/rafiki.png"),
              height: 200,
              width: double.infinity,
              fit: BoxFit.contain,
            ),

            SizedBox(height: 30),
            Text(
              'All thoughts.',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.w400),
            ),

            Text(
              'One place.',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.w400),
            ),

            Text(
              'Dive right in and clear that mind of yours ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),

            Text(
              ' writing your thoughts down. ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return HomeScreenEmpty();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff04332D),
                shape: CircleBorder(), // الشكل دائري
                padding: EdgeInsets.all(30), // حجم الدائرة
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 30, // حجم السهم
                color: Colors.white, // لون السهم
              ),
            ),
          ],
        ),
      ),
      )
    );
  }
}
