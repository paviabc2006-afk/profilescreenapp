import 'package:flutter/material.dart';
import '../widgets/profile_info_tile.dart';
import '../widgets/custom_button.dart';
import '../constants/strings.dart';
import 'blank_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 239, 238, 243),
      appBar: AppBar(
        title: const Text(
          Strings.appTitle,
          style: TextStyle(color: Color.fromARGB(255, 19, 14, 16),
          fontSize: 25,),
        ),
        centerTitle: true,
         backgroundColor: const Color.fromARGB(255, 93, 81, 148),
        elevation:10,
      ),
      body:
      
      
       Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Attractive Avatar
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Color.fromARGB(255, 218, 126, 210),
                  width: 4,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromARGB(31, 0, 0, 0),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 50,
                backgroundColor: Color.fromARGB(255, 230, 112, 112),

                child: Icon(
                  Icons.person,
                  color: Color.fromARGB(255, 253, 252, 252),
                  size: 60,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text("Sneha NS",
                style: TextStyle(fontSize: 20, 
                fontWeight: 
                FontWeight.bold,
                color: Color.fromARGB(255, 7, 2, 17),
                )
                ),
                const SizedBox(height: 5),
            const Text(
              "sneha@example.com",
             style: TextStyle(
             fontSize: 16,
             fontWeight: 
                FontWeight.bold,
                color: Color.fromARGB(255, 7, 1, 17)
  ),
  ),
            const SizedBox(height: 20),

           const ProfileInfoTile(
  title: "Mobile",
  value: "+91 9876543210",
  icon: Icons.phone,
),

const ProfileInfoTile(
  title: "Employee ID",
  value: "EMP001",
  icon: Icons.badge,
),

const ProfileInfoTile(
  title: "Department",
  value: "Developer",
  icon: Icons.work,
),

const ProfileInfoTile(
  title: "Location",
  value: "Coimbatore",
  icon: Icons.location_on,
),
            const Spacer(),

            Builder(
  builder: (context) {
    return CustomButton(
      text: Strings.editProfile,
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Edit Profile"),
              content: const Text("Editing this profile is not allowed"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );
  },
),
            const SizedBox(height: 20),
           CustomButton(
  text: Strings.logout,
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // close dialog
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // close dialog

                // go back / logout screen
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const BlankScreen(), // change if needed
                  ),
                  (route) => false,
                );
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  },
),
          ],
        ),
      ),
    );
  }
}