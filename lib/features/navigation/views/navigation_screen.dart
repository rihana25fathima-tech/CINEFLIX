import 'package:cineflix/features/downold/views/downold_screen.dart';
import 'package:cineflix/features/downold/viewmodels/downold_provider.dart';
import 'package:cineflix/features/home/views/home_screen.dart';
import 'package:cineflix/features/navigation/viewmodel/navigation_provider.dart';
import 'package:cineflix/features/navigation/widgets/bottumnvigationbar.dart';
import 'package:cineflix/features/search/views/search_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavigationScreen extends ConsumerWidget {
  const BottomNavigationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(bottomNavigationProvider);

    final screens = [
      HomeScreen(
        onSearchTap: () {
          ref.read(bottomNavigationProvider.notifier).changeIndex(1);
        },
      ),
      const SearchScreen(),
      const DownloadScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF080808),

      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: selectedIndex,
        onTap: (index) {
          ref.read(bottomNavigationProvider.notifier).changeIndex(index);

          if (index == 2) {
            ref.read(downoldProvider.notifier).loadDownolds();
          }
        },
      ),
    );
  }
}