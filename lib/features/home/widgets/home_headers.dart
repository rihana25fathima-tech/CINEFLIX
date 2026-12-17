
import 'package:cineflix/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onSearchTap;

  const HomeHeader({
    super.key,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          // Cineflix Logo
          const Text(
            'CINEFLIX',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 25,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),

          // Header Actions
          Row(
            children: [

              // Search Button
              IconButton(
                onPressed: onSearchTap,
                icon:  Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 26,
                ),
              ),

              const SizedBox(width: 8),

              // Profile
              Container(
                height: 32,
                width: 32,

                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(7),
                ),

                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}