import 'package:cineflix/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // CineFlix Logo
          const Text(
            'CINEFLIX',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),

          // Header Actions
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.search,
                  color: AppColors.whiteColor,
                  size: 27,
                ),
              ),

            SizedBox(width: 5,),

              // Profile
              const CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.primaryColor,
                child: Icon(
                  Icons.person,
                  color: AppColors.whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}