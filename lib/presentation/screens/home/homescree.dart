import 'package:flutter/material.dart';
import 'package:userprofile/core/Stroage.dart';
import 'package:userprofile/data/model/UserModel.dart';
import 'package:userprofile/presentation/screens/login/Loginpage.dart';

class HomeScreen extends StatelessWidget {
  final UserModel user;

  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${user.firstName}"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await StorageService.clearAll();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// USER IMAGE
                CircleAvatar(
                  radius: 55,
                  backgroundImage:
                      user.image != null && user.image!.isNotEmpty
                          ? NetworkImage(user.image!)
                          : const AssetImage('assets/default_user.png')
                              as ImageProvider,
                ),

                const SizedBox(height: 20),

                /// USER NAME
                Text(
                  "${user.firstName} ${user.lastName}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                /// USER EMAIL
                Text(
                  user.email,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 10),

                /// USER GENDER
                Chip(
                  label: Text(
                    user.gender.toUpperCase(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.deepPurple,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
