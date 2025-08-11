import 'package:flutter/material.dart';


//const Color _customColor=Color(0xFF9F5314);

const List<Color> colorList=[
  Colors.blue,
  Colors.yellow,
  Colors.red,
  Colors.orange,
  Colors.purple,

];




class AppTheme {

final int colorNumber;

AppTheme({
  this.colorNumber=0
}):
assert(colorNumber>=0),
assert(colorNumber<=5);

  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: colorList[colorNumber]
    );
  }
}