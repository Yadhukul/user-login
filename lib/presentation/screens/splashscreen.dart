import 'package:flutter/material.dart';
import 'package:userprofile/core/Stroage.dart';
import 'package:userprofile/data/model/UserModel.dart';
import 'package:userprofile/presentation/screens/home/homescree.dart';
import 'package:userprofile/presentation/screens/firstpage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future<void> checkLogin() async {
    try {
      final token = await StorageService.getAccessToken();
      final userMap = await StorageService.getUserInfo();

      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;

      if (token != null && userMap != null) {
        final user = UserModel.fromJson(
          Map<String, dynamic>.from(userMap),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => HomeScreen(user: user),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Firstpage()),
        );
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Firstpage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(backgroundColor: Colors.white,
      body:  Center(child: Image.asset('assets/bicycle.gif')),
    );
  }
}
