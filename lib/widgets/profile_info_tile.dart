import 'package:flutter/material.dart';

class ProfileInfoTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const ProfileInfoTile({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: const Color.fromARGB(255, 110, 10, 35),
                size: 35,
               ),
              const SizedBox(width: 10),
              Text(
              title, 
              style: 
              const TextStyle(
                 fontSize: 20,
                 color: Color.fromARGB(255, 6, 104, 117),
              fontWeight: FontWeight.bold
              ),
              ),
              
            ],
          ),
          Text(value,
           style:
            const TextStyle( fontSize: 15,
            color: Color.fromARGB(255, 3, 68, 77),
            fontWeight: FontWeight.bold
            ),
),
        ],
      ),
    );
  }
}