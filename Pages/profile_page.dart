import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 15),
              _buildProfileStats(context),
              const SizedBox(height: 20),
              _buildRecipeTab(),
              const SizedBox(height: 10),
              _buildManualGrid(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFFD5D69),
                width: 2,
              ),
              image: const DecorationImage(
                image: AssetImage('assets/images/icon1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dianne Russell',
                  style: TextStyle(
                    color: Color(0xFFFD5D69),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '@dianne_r',
                  style: TextStyle(
                    color: Color(0xFFEC888D),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStats(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/editProfile'),
            child: Container(
              width: double.infinity,
              height: 35,
              decoration: BoxDecoration(
                color: const Color(0xFFFFC6C9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: Color(0xFFEC888D),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: const Color(0xFFFFC6C9),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "60\nrecipes",
                  textAlign: TextAlign.center,
                ),
                Text(
                  "120\nFollowing",
                  textAlign: TextAlign.center,
                ),
                Text(
                  "250\nFollowers",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeTab() {
    return const Column(
      children: [
        Text(
          "Recipes",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFD5D69),
          ),
        ),
        SizedBox(height: 4),
        Divider(
          color: Color(0xFFFD5D69),
          thickness: 2,
          indent: 140,
          endIndent: 140,
        ),
      ],
    );
  }

  Widget _buildManualGrid() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: Text(
        "Recipes Grid Here...",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }
}