import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'CINEFLIX',
          style: TextStyle(
            color: Colors.red,
            fontSize: 27,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.search,
                color: Colors.white,
                size: 28,
              ),
            ),
            const CircleAvatar(
              radius: 17,
              backgroundColor: Colors.red,
              child: Icon(
                Icons.person,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}