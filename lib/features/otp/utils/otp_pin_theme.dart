import 'package:cmes/extensions/ui_extensions.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

PinTheme buildPinTheme(BuildContext context) {
  final theme = Theme.of(context);

  return PinTheme(
    width: context.scaledWidth(56),
    height: context.scaledHeight(64),
    textStyle: TextStyle(
      fontSize: context.scaledHeight(22),
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 6,
          offset: const Offset(0, 4),
        ),
      ],
    ),
  );
}

PinTheme buildErrorPinTheme(BuildContext context) {
  final pinTheme = buildPinTheme(context);

  return pinTheme.copyWith(
    decoration: pinTheme.decoration!.copyWith(
      border: Border.all(color: Colors.red, width: 2),
      color: Colors.red.withOpacity(0.1),
    ),
  );
}
