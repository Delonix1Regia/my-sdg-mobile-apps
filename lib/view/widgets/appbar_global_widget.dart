import 'package:flutter/material.dart';

class AppbarGlobalWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final double height;
  final Color backgroundColor;
  final Color titleColor;

  const AppbarGlobalWidget({
    super.key,
    required this.title,
    this.height = 44,
    this.backgroundColor = const Color.fromARGB(255, 7, 26, 60),
    this.titleColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      title: Padding(
        padding: const EdgeInsets.only(top: 13.5, bottom: 11.5),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
