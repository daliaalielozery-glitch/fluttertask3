import 'package:flutter/material.dart';

class GenderContainer extends StatelessWidget {
  //final to make things constant
  final String title;
  final IconData icon;
  final void Function()? onTap;
  final Color? color;
  const GenderContainer({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 180,
          width: 155,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color,
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 120),
              Text(
                title,
                style: TextStyle(fontSize: 20, color: Color(0xff8B8C9E)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
