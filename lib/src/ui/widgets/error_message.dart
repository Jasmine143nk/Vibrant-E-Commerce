import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import 'custom_buttons.dart';

class ErrorMessage extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorMessage({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          message,
          style: const TextStyle(color: AppColors.error, fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        CustomElevatedButton(
          text: AppStrings.retry,
          onPressed: onRetry,
        ),
      ],
    );
  }
}
