import 'package:flutter/material.dart';

class MyMessageBubble extends StatelessWidget {
    final String text;
  final String? imageUrl;
  const MyMessageBubble({super.key, required this.text, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final ColorScheme color= Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.secondary,
           borderRadius: BorderRadius.circular(10)
        
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(text, style: TextStyle(color: Colors.white),),
          ),
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}