import '../models/verification_request.dart';

class LineageException implements Exception {
  final String message;

  const LineageException(this.message);

  @override
  String toString() => message;
}

class SecurityService {
  const SecurityService();

  void validateRequest(VerificationRequest request) {
    if (request.predecessorId.trim().isEmpty) {
      throw const LineageException(
        'Missing predecessor lineage.',
      );
    }

    if (request.lsaId.trim().isEmpty) {
      throw const LineageException(
        'Missing LSA ID.',
      );
    }

    if (request.parentConsentCode.trim().isEmpty) {
      throw const LineageException(
        'Missing parent consent code.',
      );
    }
  }
}