import 'package:flutter/material.dart';

class VerifySubmitButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isLocked;

  const VerifySubmitButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = isLoading || isLocked;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: disabled ? null : onPressed,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: buildChild(),
      ),
    );
  }

  Widget buildChild() {
    if (isLoading) {
      return const SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.2,
        ),
      );
    }

    if (isLocked) {
      return const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_outline, size: 20),
          SizedBox(width: 8),
          Text('Verification Locked'),
        ],
      );
    }

    return const Text(
      'Verify & Submit',
      style: TextStyle(
        fontWeight: FontWeight.w600,
      ),
    );
  }
}