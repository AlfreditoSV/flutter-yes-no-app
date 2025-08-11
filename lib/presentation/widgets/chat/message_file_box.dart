import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class MessageFileBox extends ConsumerWidget {

  final ValueChanged<String> onValue;
  const MessageFileBox({required this.onValue, super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {


    //final ColorScheme color = Theme.of(context).colorScheme;

    final textController=TextEditingController();

    final focusNode=FocusNode();

    final outlineInputBorder=UnderlineInputBorder(
        borderSide: BorderSide(
          color: Colors.transparent
        ),
        borderRadius: BorderRadius.circular(40)
    );

    final decorationInput=InputDecoration(
      hintText: 'Escribir mensaje',
        enabledBorder: outlineInputBorder,
        focusedBorder: outlineInputBorder,
        filled: true,
        suffixIcon: IconButton(onPressed: (){
          final textValue=textController.value.text;
           textController.clear();
           onValue(textValue);

        }, icon: Icon(Icons.send_outlined))

      );

    return TextFormField(
      onTapUpOutside: (event) => focusNode.unfocus(),
      focusNode: focusNode,
      controller: textController,
      decoration: decorationInput,
      onFieldSubmitted: (value) {
        textController.clear();
        focusNode.requestFocus();
        onValue(value);

      },
   
    );
  }
}