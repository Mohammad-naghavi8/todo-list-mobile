// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

class UpTodoPrimaryButton extends StatelessWidget {
  const UpTodoPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(onPressed: onPressed, child: Text(label));

    if (!expand) {
      return button;
    }

    return SizedBox(
      width: double.infinity,
      height: AppSpacing.minTapTarget,
      child: button,
    );
  }
}

class UpTodoOutlinedButton extends StatelessWidget {
  const UpTodoOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton(onPressed: onPressed, child: Text(label));

    if (!expand) {
      return button;
    }

    return SizedBox(
      width: double.infinity,
      height: AppSpacing.minTapTarget,
      child: button,
    );
  }
}
