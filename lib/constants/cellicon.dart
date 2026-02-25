import 'package:flutter/cupertino.dart';
import 'package:menestral/constants/app_colors.dart';

// ignore: must_be_immutable
class Cellicon extends StatelessWidget {
  Icon icon;
  String text;
  Color? color;
  double? width;

  Cellicon({super.key, required this.icon, required this.text, this.color, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width != null ? width! + 30 : 90,
      child: Row(
        children: [
          icon,
          const SizedBox(width: 6),
          SizedBox(
            width: width ?? 60,
            child: Text(
              text,
              style: TextStyle(
                color: color ?? AppColors.semantics.text.secondary,
                fontSize: 14,
              ),
              overflow: TextOverflow.clip,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}