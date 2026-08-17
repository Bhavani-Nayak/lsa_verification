import 'package:flutter/material.dart';

import '../../models/verification_request.dart';
import '../../services/compliance_api_service.dart';
import '../../services/friction_logger.dart';
import '../../services/security_service.dart';

enum VerificationStatus {
  idle,
  processing,
  quarantined,
  success,
}

class LsaVerificationController extends ChangeNotifier {
  final TextEditingController consentCodeController =
  TextEditingController();

  final SecurityService securityService;
  final ComplianceApiService complianceApiService;
  final FrictionLogger frictionLogger;

  VerificationStatus status = VerificationStatus.idle;

  String? errorMessage;

  String predecessorId = 'PRED-9982-XYZ';
  String lsaId = 'LSA-7049';
  
  LsaVerificationController({
    SecurityService? securityService,
    ComplianceApiService? complianceApiService,
    FrictionLogger? frictionLogger,
  })  : securityService = securityService ?? const SecurityService(),
        complianceApiService =
            complianceApiService ?? ComplianceApiService(),
        frictionLogger = frictionLogger ?? FrictionLogger();

  void startConsentCodeTracking() {
    frictionLogger.startTracking(
      field: 'parent_consent_code',
    );
  }

  void stopConsentCodeTracking() {
    frictionLogger.stopTracking();
  }

  Future<void> verify() async {
    stopConsentCodeTracking();

    errorMessage = null;

    final request = VerificationRequest(
      predecessorId: predecessorId,
      lsaId: lsaId,
      parentConsentCode: consentCodeController.text.trim(),
      timestampUtc: DateTime.now().toUtc(),
    );

    try {
      securityService.validateRequest(request);

      status = VerificationStatus.processing;
      notifyListeners();

      final response = await complianceApiService.verify(request);

      if (response['status'] == null) {
        throw const ComplianceApiException(
          'Data Quarantined – Timeout Compliance Failure',
        );
      }

      status = VerificationStatus.success;
    } on LineageException catch (error) {
      quarantine(error.message);
    } on ComplianceApiException catch (error) {
      quarantine(error.message);
    } catch (_) {
      quarantine(
        'Data Quarantined – Timeout Compliance Failure',
      );
    }

    notifyListeners();
  }

  void resetScreen() {
    stopConsentCodeTracking();

    consentCodeController.clear();

    predecessorId = 'PRED-9982-XYZ';
    lsaId = 'LSA-7049';

    errorMessage = null;

    status = VerificationStatus.idle;

    notifyListeners();
  }

  void quarantine(String message) {
    status = VerificationStatus.quarantined;
    errorMessage = message;

    consentCodeController.clear();

    stopConsentCodeTracking();
  }

  void reset() {
    consentCodeController.clear();

    errorMessage = null;
    status = VerificationStatus.idle;

    notifyListeners();
  }

  @override
  void dispose() {
    consentCodeController.dispose();
    frictionLogger.dispose();
    complianceApiService.dispose();

    super.dispose();
  }
}

final lsaVerificationController = LsaVerificationController();