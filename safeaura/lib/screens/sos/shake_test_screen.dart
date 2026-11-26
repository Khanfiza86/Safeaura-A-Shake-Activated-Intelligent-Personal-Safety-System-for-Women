import 'package:flutter/material.dart';

import '../../services/shake_detector.dart';
import '../../services/sos_service.dart';

class ShakeTestScreen extends StatefulWidget {
  const ShakeTestScreen({super.key});

  @override
  State<ShakeTestScreen> createState() =>
      _ShakeTestScreenState();
}

class _ShakeTestScreenState extends State<ShakeTestScreen> {
  final ShakeDetector _shakeDetector = ShakeDetector();
  final SosService _sosService = SosService();

  bool _isEnabled = false;
  bool _isSendingSOS = false;

  String _status = 'Shake detection is disabled';

  static const Color purple = Color(0xFF57489E);

  void _startDetection() {
    _shakeDetector.startListening(
      onShakeDetected: _handleShake,
    );

    setState(() {
      _isEnabled = true;
      _status = 'Shake detection is active';
    });
  }

  void _stopDetection() {
    _shakeDetector.stopListening();

    setState(() {
      _isEnabled = false;
      _status = 'Shake detection is disabled';
    });
  }

  Future<void> _handleShake() async {
    if (_isSendingSOS || !mounted) return;

    setState(() {
      _isSendingSOS = true;
      _status = 'Shake detected! Activating SOS...';
    });

    try {
      await _sosService.triggerSOS();

      if (!mounted) return;

      setState(() {
        _status = 'SOS activated! Location saved.';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'SOS activated successfully!',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _status = 'SOS failed: $error';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('SOS failed: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSendingSOS = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _shakeDetector.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shake Detection Test'),
        backgroundColor: purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.phone_android,
                size: 90,
                color: purple,
              ),
              const SizedBox(height: 24),
              const Text(
                'SafeAura Emergency SOS',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                _status,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSendingSOS
                      ? null
                      : (_isEnabled
                          ? _stopDetection
                          : _startDetection),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _isEnabled ? Colors.red : purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                  ),
                  child: Text(
                    _isEnabled
                        ? 'Stop Shake Detection'
                        : 'Enable Shake Detection',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Hold your phone securely and shake it '
                'firmly three times.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
