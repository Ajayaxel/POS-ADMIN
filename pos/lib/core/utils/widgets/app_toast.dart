import 'dart:async';
import 'package:flutter/material.dart';

class AppToast {
  static OverlayEntry? _overlayEntry;
  static Timer? _timer;

  /// Shows a success toast top-right
  static void showSuccess(BuildContext context, String message) {
    _show(context, message, Colors.green);
  }

  /// Shows an error toast top-right
  static void showError(BuildContext context, String message) {
    _show(context, message, Colors.red);
  }

  static void _show(BuildContext context, String message, Color textColor) {
    _overlayEntry?.remove();
    _timer?.cancel();

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 40,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 320,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: textColor.withOpacity(0.2), width: 1),
            ),
            child: Row(
              children: [
                Icon(
                  textColor == Colors.green ? Icons.check_circle : Icons.error,
                  color: textColor,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);

    _timer = Timer(const Duration(seconds: 4), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }
}
