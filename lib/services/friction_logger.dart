import 'dart:async';

class FrictionLogger {
  Timer? timer;
  DateTime? focusTime;

  void startTracking({
    required String field,
  }) {
    stopTracking();

    focusTime = DateTime.now();

    timer = Timer(
      const Duration(seconds: 5),
          () {
        logFriction(field);
      },
    );
  }

  void stopTracking() {
    timer?.cancel();
    timer = null;
    focusTime = null;
  }

  void logFriction(String field) {
    if (focusTime == null) {
      return;
    }

    final duration = DateTime.now().difference(focusTime!);

    print(
      '[UI_FRICTION_LOG] '
          'Timestamp: ${DateTime.now().toUtc().toIso8601String()} | '
          'Field: $field | '
          'Hesitation Duration: '
          '${duration.inMilliseconds / 1000}s',
    );

    timer = null;
  }

  void dispose() {
    stopTracking();
  }
}