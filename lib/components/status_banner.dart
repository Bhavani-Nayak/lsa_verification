import 'package:flutter/material.dart';
import 'package:lsa_verification/presentations/lsa_verification/controller.dart';


class StatusBanner extends StatelessWidget {
  final VerificationStatus status;
  final String? message;

  const StatusBanner({
    super.key,
    required this.status,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final config = statusConfig;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: config.borderColor,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            config.icon,
            color: config.iconColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  config.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message ?? config.description,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  StatusConfig get statusConfig {
    switch (status) {
      case VerificationStatus.idle:
        return StatusConfig(
          title: 'Ready for verification',
          description: 'Waiting for submission.',
          icon: Icons.info_outline,
          backgroundColor: Colors.grey.shade100,
          borderColor: Colors.grey.shade300,
          iconColor: Colors.grey.shade700,
        );

      case VerificationStatus.processing:
        return StatusConfig(
          title: 'Processing verification...',
          description: 'Validating compliance data.',
          icon: Icons.sync,
          backgroundColor: Colors.blue.shade50,
          borderColor: Colors.blue.shade200,
          iconColor: Colors.blue.shade700,
        );

      case VerificationStatus.quarantined:
        return StatusConfig(
          title: 'Data Quarantined',
          description: 'Verification has been blocked.',
          icon: Icons.warning_amber_rounded,
          backgroundColor: Colors.orange.shade50,
          borderColor: Colors.orange.shade200,
          iconColor: Colors.orange.shade700,
        );

      case VerificationStatus.success:
        return StatusConfig(
          title: 'Verification Successful',
          description: 'LSA compliance verification completed.',
          icon: Icons.check_circle_outline,
          backgroundColor: Colors.green.shade50,
          borderColor: Colors.green.shade200,
          iconColor: Colors.green.shade700,
        );
    }
  }
}

class StatusConfig {
  final String title;
  final String description;
  final IconData icon;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;

  const StatusConfig({
    required this.title,
    required this.description,
    required this.icon,
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
  });
}