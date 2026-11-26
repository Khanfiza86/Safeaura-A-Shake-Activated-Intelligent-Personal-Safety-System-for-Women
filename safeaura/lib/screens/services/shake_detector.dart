import 'dart:async';
import 'dart:math' as math;

import 'package:sensors_plus/sensors_plus.dart';

typedef ShakeCallback = void Function();

/// Detects a shake gesture from the device accelerometer.
class ShakeDetector {
  ShakeDetector({
    this.onShake,
    this.shakeThreshold = 15.0,
    this.minimumShakeInterval = const Duration(milliseconds: 600),
    this.minimumShakeCount = 3,
  })  : assert(shakeThreshold > 0),
        assert(minimumShakeCount > 0);

  final ShakeCallback? onShake;

  /// Minimum magnitude needed to count as a shake.
  final double shakeThreshold;

  /// Minimum delay between two shake events.
  final Duration minimumShakeInterval;

  /// Number of recent acceleration samples used to confirm a shake pattern.
  final int minimumShakeCount;

  StreamSubscription<UserAccelerometerEvent>? _subscription;
  DateTime? _lastShakeAt;
  final List<double> _recentMagnitudes = [];

  bool get isListening => _subscription != null;

  void startListening() {
    if (_subscription != null) {
      return;
    }

    _subscription = userAccelerometerEvents.listen((event) {
      final magnitude = math.sqrt(
        math.pow(event.x, 2) +
            math.pow(event.y, 2) +
            math.pow(event.z, 2),
      );

      _recentMagnitudes.add(magnitude);
      while (_recentMagnitudes.length > minimumShakeCount) {
        _recentMagnitudes.removeAt(0);
      }

      final now = DateTime.now();
      final lastShakeDelta =
          _lastShakeAt == null ? null : now.difference(_lastShakeAt!);

      final peakMagnitude = _recentMagnitudes.isEmpty
          ? magnitude
          : _recentMagnitudes.reduce(math.max);

      final shouldTrigger =
          peakMagnitude >= shakeThreshold &&
          (lastShakeDelta == null || lastShakeDelta >= minimumShakeInterval);

      if (!shouldTrigger) {
        return;
      }

      _lastShakeAt = now;
      _recentMagnitudes.clear();
      onShake?.call();
    });
  }

  void stopListening() {
    _subscription?.cancel();
    _subscription = null;
    _recentMagnitudes.clear();
  }

  void dispose() {
    stopListening();
  }
}
 