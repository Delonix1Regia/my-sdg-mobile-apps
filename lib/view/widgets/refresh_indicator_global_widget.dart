import 'package:flutter/material.dart';

class RefreshIndicatorGlobalWidget extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final Color color;
  final Color backgroundColor;
  final double edgeOffset;

  const RefreshIndicatorGlobalWidget({
    super.key,
    required this.child,
    required this.onRefresh,
    this.color = const Color.fromARGB(255, 7, 26, 60),
    this.backgroundColor = Colors.white,
    this.edgeOffset = 50,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: color,
      backgroundColor: backgroundColor,
      edgeOffset: edgeOffset,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
