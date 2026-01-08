import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';

class TodotitleCard extends StatelessWidget {
  const TodotitleCard({
    super.key,
    required this.icon,
    required this.text,
    required this.color,
    required this.screen,
  });
  final String icon;
  final String text;
  final Color color;
  final Widget screen;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(10),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(icon),
        ),
        title: Text(text),
        subtitle: SizedBox(), // just for spacing
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => screen));
        },
      ),
    );
  }
}
