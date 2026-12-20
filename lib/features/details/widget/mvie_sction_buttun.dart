import 'package:flutter/material.dart';

class MovieActionButtons extends StatelessWidget {
  final VoidCallback onSave;

  const MovieActionButtons({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.play_arrow),
            label: Text('Play'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),
        ),

        SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton.icon(
            onPressed: onSave,
            icon: Icon(Icons.download),
            label: Text('Save to Downloads'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white38),
            ),
          ),
        ),
      ],
    );
  }
}