import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class eventdateortime extends StatelessWidget {
  Widget iconsDateOrTime;
  String DateOrTimeEvent;
  String chooseDateOrTime;
  VoidCallback OnTextDateOrTimeFun;
  eventdateortime({
    super.key,
    required this.iconsDateOrTime,
    required this.DateOrTimeEvent,
    required this.chooseDateOrTime,
    required this.OnTextDateOrTimeFun,
  });

  @override
  Widget build(BuildContext context) {
    var size =MediaQuery.of(context).size;
    return Row(
      spacing: size.width*0.02,
      children: [
        iconsDateOrTime,
        Text(DateOrTimeEvent, style: Theme.of(context).textTheme.labelMedium),
        Spacer(),
        TextButton(
          onPressed: OnTextDateOrTimeFun,
          child: Text(
            chooseDateOrTime,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
      ],
    );
  }
}
