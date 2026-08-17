import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/verification_request.dart';

enum ApiTestScenario {
  real,
  success,
  serverError,
  nullStatus,
}

class ComplianceApiException implements Exception {
  final String message;

  const ComplianceApiException(this.message);

  @override
  String toString() => message;
}

class ComplianceApiService {
  final http.Client client;
  final ApiTestScenario scenario;

  ComplianceApiService({
    http.Client? client,
    this.scenario = ApiTestScenario.real,
  }) : client = client ?? http.Client();

  static const String endpoint =
      'https://api.habotconnect.com/v1/compliance/verify';

  static const String logicHash =
      'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

  Future<Map<String, dynamic>> verify(
      VerificationRequest request,
      ) async {
    if (scenario != ApiTestScenario.real) {
      return mockResponse();
    }

    final traceId = generateTraceId();

    final response = await client.post(
      Uri.parse(endpoint),
      headers: {
        'Content-Type': 'application/json',
        'x-trace-id': traceId,
        'x-logic-hash': logicHash,
      },
      body: jsonEncode(
        request.toJson(),
      ),
    );

    if (response.statusCode >= 500) {
      throw const ComplianceApiException(
        'Data Quarantined – Timeout Compliance Failure',
      );
    }

    if (response.statusCode < 200 ||
        response.statusCode >= 300) {
      throw ComplianceApiException(
        'Compliance request failed with status '
            '${response.statusCode}.',
      );
    }

    if (response.body.trim().isEmpty) {
      throw const ComplianceApiException(
        'Data Quarantined – Timeout Compliance Failure',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! Map<String, dynamic>) {
      throw const ComplianceApiException(
        'Data Quarantined – Timeout Compliance Failure',
      );
    }

    if (decoded['status'] == null) {
      throw const ComplianceApiException(
        'Data Quarantined – Timeout Compliance Failure',
      );
    }

    return decoded;
  }

  Map<String, dynamic> mockResponse() {
    switch (scenario) {
      case ApiTestScenario.success:
        return {
          'status': 'verified',
        };

      case ApiTestScenario.serverError:
        throw const ComplianceApiException(
          'Data Quarantined – Timeout Compliance Failure',
        );

      case ApiTestScenario.nullStatus:
        throw const ComplianceApiException(
          'Data Quarantined – Timeout Compliance Failure',
        );

      case ApiTestScenario.real:
        throw StateError('Invalid test scenario.');
    }
  }

  String generateTraceId() {
    final timestamp = DateTime.now()
        .microsecondsSinceEpoch
        .toRadixString(16);

    return '$timestamp-$timestamp-$timestamp-$timestamp-$timestamp';
  }

  void dispose() {
    client.close();
  }
}