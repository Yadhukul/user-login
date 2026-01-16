import 'package:flutter/material.dart';
import 'package:userprofile/presentation/screens/login/Loginpage.dart';
import 'package:userprofile/presentation/screens/signup.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      body: Column(
      children: [
        SizedBox(height: 100,),
        Text('Wellcome',style: const TextStyle(fontSize: 30,color: Colors.black87,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text('Here you log in securely',style: TextStyle(color: const Color.fromARGB(255, 131, 129, 129)),),
        SizedBox(height: 10,),
        Image.asset('assets/b99ff4b533abace4600fea523ac5f779.jpg'),
        SizedBox(height: 15,),  

   
         SizedBox(
              width: 280,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => LoginScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 255, 255), // light blue
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(color: Colors.black,width: 2)
                  ),
                ),
                child: const Text(
                  "Log in",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        SizedBox(height: 25,),

         SizedBox(
              width: 280,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => SignupScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 160, 136, 175), // light blue
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(color: Colors.black,width: 2)
                  ),
                ),
                child: const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        
        
        
        ],),);
  }
}