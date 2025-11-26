import 'package:flutter/material.dart';

class AlertDialogHelper {
  static void showAlertDialog({
    required BuildContext context,
    required String title,
    required String message,
    String? positiveButtonText,
    String? negativeButtonText,
    required VoidCallback onPositiveButtonPressed,
    VoidCallback? onNegativeButtonPressed,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            // Negative Button (optional)
            if (negativeButtonText != null)
              TextButton(
                onPressed: () {
                  if (onNegativeButtonPressed != null) {
                    onNegativeButtonPressed();
                  }
                  Navigator.of(context).pop();
                },
                child: Text(negativeButtonText),
              ),
            // Positive Button (required)
            TextButton(
              onPressed: () {
                onPositiveButtonPressed();
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text(positiveButtonText ?? 'OK'),
            ),
          ],
        );
      },
    );
  }
}
