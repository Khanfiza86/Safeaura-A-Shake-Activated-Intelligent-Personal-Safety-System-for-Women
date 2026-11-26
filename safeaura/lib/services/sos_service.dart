import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';

class SosService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> triggerSOS() async {
    final User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception(
        'Please log in before triggering SOS.',
      );
    }

    // Check whether location services are enabled.
    final bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception(
        'Please enable location services.',
      );
    }

    // Check location permission.
    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permission is required for SOS.',
      );
    }

    // Get current GPS location.
    final Position position =
        await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      ),
    );

    // Save emergency alert to Firebase Firestore.
    await _firestore.collection('sos_alerts').add({
      'userId': user.uid,
      'latitude': position.latitude,
      'longitude': position.longitude,
      'triggerType': 'shake',
      'status': 'active',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
