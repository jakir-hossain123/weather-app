import 'package:flutter/material.dart';

class EmoticonFace extends StatelessWidget {
  final String emoji;
  const EmoticonFace({
    super.key,
    required this.emoji
  });

  @override
  Widget build(BuildContext context) {
    return
        Container(
          decoration: BoxDecoration(
              color: Colors.blue[600],
              borderRadius: BorderRadius.circular(12)
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child:Center(child: Text(
               emoji,
              style: TextStyle(
                fontSize: 28
              ),
            )),
          ),
    );
  }
}
