import 'package:flutter/material.dart';

class HerMessageBubble extends StatelessWidget {

  final String text;
  final String? imageUrl;
  const HerMessageBubble({super.key, required this.text, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final ColorScheme color = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.tertiary,
            borderRadius: BorderRadius.circular(10),
          ),
          
        ),
        SizedBox(height: 10),
      if(imageUrl!=null)
        _ImageBubble(imageUrl: imageUrl,),

        SizedBox(height: 10),
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {
final String? imageUrl;
const _ImageBubble({this.imageUrl});
  @override
  Widget build(BuildContext context) {

    final size= MediaQuery.of(context).size;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(imageUrl??"",
      width: size.width*0.7,
      height: 150,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if(loadingProgress==null)return child;
        return Container(
          width: size.width*0.7,
          height: 150,
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          child: Text('...escribiendo',textAlign: TextAlign.start,),
          

        );
      },
      
      ));
  }
}
