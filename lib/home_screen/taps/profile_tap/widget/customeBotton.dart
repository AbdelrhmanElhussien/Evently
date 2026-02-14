import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class Customebotton extends StatelessWidget {
  String text;
  VoidCallback? onPressed;
   Customebotton({super.key , required this.text,this.onPressed });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return ElevatedButton(
        onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:Theme.of(context).canvasColor,
        padding: EdgeInsets.symmetric(vertical:size.height*0.008 ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17)
        )
      ),
        child: Text(text, style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Colors.white
        ),));
  }
}
