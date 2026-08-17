import 'package:flutter/material.dart';

import '../../components/consent_code_field.dart';
import '../../components/lsa_id_field.dart';
import '../../components/predecessor_id_field.dart';
import '../../components/status_banner.dart';
import '../../components/verification_header.dart';
import '../../components/verify_submit_button.dart';
import 'controller.dart';

class LsaVerificationScreen extends StatelessWidget {
  const LsaVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: lsaVerificationController,
      builder: (context, _) {
        final controller = lsaVerificationController;

        final isProcessing =
            controller.status == VerificationStatus.processing;

        final isLocked =
            controller.status == VerificationStatus.quarantined;

        return Scaffold(
          backgroundColor: const Color(0xFFF7F8FA),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 600,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const VerificationHeader(),

                      const SizedBox(height: 24),

                      StatusBanner(
                        status: controller.status,
                        message: controller.errorMessage,
                      ),

                      const SizedBox(height: 28),

                      Text(
                        'Verification Details',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 18),

                      LsaIdField(
                        value: controller.lsaId,
                      ),

                      const SizedBox(height: 18),

                      ConsentCodeField(
                        controller:
                        controller.consentCodeController,
                        onFocus:
                        controller.startConsentCodeTracking,
                        onInteraction:
                        controller.stopConsentCodeTracking,
                      ),

                      const SizedBox(height: 18),

                      PredecessorIdField(
                        value: controller.predecessorId,
                      ),

                      const SizedBox(height: 24),

                      SecurityNotice(),

                      const SizedBox(height: 24),

                      VerifySubmitButton(
                        onPressed:
                        isProcessing || isLocked
                            ? null
                            : controller.verify,
                        isLoading: isProcessing,
                        isLocked: isLocked,
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: isProcessing
                              ? null
                              : controller.reset,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reset Verification'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SecurityNotice extends StatelessWidget {
  const SecurityNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .primary
            .withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.shield_outlined,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Verification checks must pass before '
                  'compliance data can be submitted.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}