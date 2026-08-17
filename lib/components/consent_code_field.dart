import 'package:flutter/material.dart';

class ConsentCodeField extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final VoidCallback? onFocus;
  final VoidCallback? onInteraction;

  const ConsentCodeField({
    super.key,
    required this.controller,
    this.errorText,
    this.onFocus,
    this.onInteraction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Parent Consent Code',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Focus(
          onFocusChange: (hasFocus) {
            if (hasFocus) {
              onFocus?.call();
            }
          },
          child: TextFormField(
            controller: controller,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              onInteraction?.call();
            },
            decoration: InputDecoration(
              hintText: 'Enter consent code',
              errorText: errorText,
              prefixIcon: const Icon(
                Icons.verified_user_outlined,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}