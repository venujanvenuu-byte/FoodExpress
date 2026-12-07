import 'edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color primaryColor = Color(0xFFFF6D00);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Profile',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );


            },
          ),
        ],
        title: const Text('My Profile'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: user == null
          ? const Center(
        child: Text('Please login first.'),
      )
          : StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Unable to load profile.'),
            );
          }

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: primaryColor,
              ),
            );
          }

          final data = snapshot.data?.data()
          as Map<String, dynamic>? ??
              {};

          final name = (data['name'] ??
              data['fullName'] ??
              user.displayName ??
              'Customer')
              .toString();

          final email = user.email ?? 'Not provided';

          final phone = (data['phone'] ??
              data['phoneNumber'] ??
              'Not provided')
              .toString();

          final address =
          (data['address'] ?? 'Not provided')
              .toString();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFFFFE0B2),
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'FoodExpress Customer',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 30),
                profileTile(
                  Icons.person_outline,
                  'Full Name',
                  name,
                ),
                profileTile(
                  Icons.email_outlined,
                  'Email Address',
                  email,
                ),
                profileTile(
                  Icons.phone_outlined,
                  'Phone Number',
                  phone,
                ),
                profileTile(
                  Icons.location_on_outlined,
                  'Delivery Address',
                  address,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget profileTile(
      IconData icon,
      String title,
      String value,
      ) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: primaryColor,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}