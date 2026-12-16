import 'package:flutter/material.dart';

class EmptyDownloads extends StatelessWidget {
  const EmptyDownloads({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.download_for_offline_outlined,
            size: 65,
            color: Colors.grey,
          ),
          SizedBox(height: 15),
          Text(
            'No Downloads Yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}