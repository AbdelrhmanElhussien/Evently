import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class Tabitem extends StatelessWidget {
  bool isSelecetd;
  String text;
  Color selected;
  Color Unselected;
  Color selectedBorder;
  Color UnselectedBorder;
  TextStyle UnselectedTextStyle;
  TextStyle selectedTextStyle;
  double borderRadius;
  Tabitem({
    super.key,
    required this.text,
    required this.isSelecetd,
    required this.selected,
    required this.Unselected,
    required this.selectedBorder,
    required this.UnselectedBorder,
    required this.selectedTextStyle,
    required this.UnselectedTextStyle,
    required this.borderRadius
  });

  @override
  Widget build(BuildContext context) {
    var themeProvider =Provider.of<appThemeProvider>(context);
    var size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(vertical: size.height*0.009 , horizontal: size.width*0.08),
      margin: EdgeInsets.symmetric(horizontal: size.width*0.02),
      decoration: BoxDecoration(
        color: isSelecetd ? selected : Unselected,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          width: 2,
          color: isSelecetd ? selectedBorder : UnselectedBorder
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(text, style:isSelecetd ? selectedTextStyle: UnselectedTextStyle,),
        ],
      ),
    );
  }
}
