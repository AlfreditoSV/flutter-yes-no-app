import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MessageFileBox extends StatelessWidget {
  const MessageFileBox({super.key});


  @override
  Widget build(BuildContext context) {

    final ColorScheme color = Theme.of(context).colorScheme;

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
          print ('Por boton de Icon, $textValue');
          textController.clear();

        }, icon: Icon(Icons.send_outlined))

      );

    return TextFormField(
      onTapUpOutside: (event) => focusNode.unfocus(),
      focusNode: focusNode,
      controller: textController,
      decoration: decorationInput,
      onFieldSubmitted: (value) {
        print('Por FieldSubmitted $value');
        textController.clear();
        focusNode.requestFocus();

      },
   
    );
  }
}