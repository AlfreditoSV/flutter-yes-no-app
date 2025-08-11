import 'package:flutter/material.dart';

class HerMessageBubble extends StatelessWidget {
  const HerMessageBubble({super.key});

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
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Hola como estamos',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        SizedBox(height: 10),

        _ImageBubble(),

        SizedBox(height: 10),
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final size= MediaQuery.of(context).size;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network('https://yesno.wtf/assets/no/27-8befe9bcaeb66f865dd3ecdcf8821f51.gif',
      width: size.width*0.7,
      height: 150,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if(loadingProgress==null)return child;
        return Container(
          width: size.width*0.7,
          height: 150,
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          child: Text('...Cargando',textAlign: TextAlign.start,),
          

        );
      },
      
      ));
  }
}
