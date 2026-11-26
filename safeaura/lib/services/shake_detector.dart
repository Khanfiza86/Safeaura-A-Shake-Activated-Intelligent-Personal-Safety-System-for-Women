import 'dart:async';
import 'dart:math' as math;

import 'package:sensors_plus/sensors_plus.dart';

class ShakeDetector {
  StreamSubscription<AccelerometerEvent>? _subscription;

  DateTime? _lastShakeTime;
  DateTime? _firstShakeTime;
  DateTime? _lastTriggerTime;

  int _shakeCount = 0;
  bool _isListening = false;

  static const double shakeThreshold = 18.0;
  static const int requiredShakes = 3;

  static const Duration shakeWindow = Duration(seconds: 3);
  static const Duration shakeCooldown = Duration(seconds: 10);

  bool get isListening => _isListening;

  void startListening({
    required Future<void> Function() onShakeDetected,
  }) {
    if (_isListening) return;

    _isListening = true;

    _subscription = accelerometerEventStream().listen(
      (AccelerometerEvent event) {
        final double magnitude = math.sqrt(
          event.x * event.x +
              event.y * event.y +
              event.z * event.z,
        );

        final DateTime now = DateTime.now();

        // Ignore movements below the threshold.
        if (magnitude < shakeThreshold) return;

        // Prevent counting the same movement repeatedly.
        if (_lastShakeTime != null &&
            now.difference(_lastShakeTime!) <
                const Duration(milliseconds: 350)) {
          return;
        }

        _lastShakeTime = now;

        // Reset if the shakes are too far apart.
        if (_firstShakeTime != null &&
            now.difference(_firstShakeTime!) > shakeWindow) {
          _shakeCount = 0;
          _firstShakeTime = null;
        }

        if (_shakeCount == 0) {
          _firstShakeTime = now;
        }

        _shakeCount++;

        // Trigger SOS after three detected shakes.
        if (_shakeCount >= requiredShakes) {
          _shakeCount = 0;
          _firstShakeTime = null;

          // Prevent repeated triggers during cooldown.
          if (_lastTriggerTime != null &&
              now.difference(_lastTriggerTime!) <
                  shakeCooldown) {
            return;
          }

          _lastTriggerTime = now;

          unawaited(onShakeDetected());
        }
      },
      onError: (Object error) {
        // Handle sensor errors if required.
      },
    );
  }

  void stopListening() {
    _subscription?.cancel();
    _subscription = null;

    _isListening = false;
    _shakeCount = 0;
    _lastShakeTime = null;
    _firstShakeTime = null;
  }

  void dispose() {
    stopListening();
  }
}