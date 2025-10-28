import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

enum SnackbarType { success, error, warning, info }

void showSnackbar({
  required BuildContext context,
  required SnackbarType type,
  required String message,
}) {
  AnimatedSnackBar.material(
    message,
    type:
        type == SnackbarType.success
            ? AnimatedSnackBarType.success
            : type == SnackbarType.info
            ? AnimatedSnackBarType.info
            : type == SnackbarType.warning
            ? AnimatedSnackBarType.warning
            : AnimatedSnackBarType.error,
    duration: const Duration(seconds: 4),
    mobileSnackBarPosition: MobileSnackBarPosition.top,
    desktopSnackBarPosition: DesktopSnackBarPosition.topCenter,
    snackBarStrategy: RemoveSnackBarStrategy(),
  ).show(context);
}
