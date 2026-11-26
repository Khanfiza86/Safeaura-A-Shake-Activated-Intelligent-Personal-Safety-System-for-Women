// lib/services/app_provider.dart
// Central state management using Provider

import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../models/contact_model.dart';
import '../models/alert_model.dart';


// ================================================================
// AUTH PROVIDER
// ================================================================

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool _hasSeenOnboarding = false;

  UserModel? _user;


  // ============================================================
  // GETTERS
  // ============================================================

  bool get isLoggedIn => _isLoggedIn;

  bool get hasSeenOnboarding =>
      _hasSeenOnboarding;

  UserModel? get user => _user;


  // ============================================================
  // LOGIN
  // ============================================================

  Future<bool> login(
    String phone,
    String password,
  ) async {

    await Future.delayed(
      const Duration(seconds: 1),
    );

    if (phone.isNotEmpty &&
        password.isNotEmpty) {

      _isLoggedIn = true;

      _user = UserModel.dummy;

      notifyListeners();

      return true;
    }

    return false;
  }


  // ============================================================
  // REGISTER
  // ============================================================

  Future<bool> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {

    await Future.delayed(
      const Duration(seconds: 1),
    );

    _isLoggedIn = true;

    _user = UserModel(
      id: 'usr_new',
      name: name,
      phone: phone,
      email: email,
      joinedAt: DateTime.now(),
    );

    notifyListeners();

    return true;
  }


  // ============================================================
  // COMPLETE ONBOARDING
  // ============================================================

  void completeOnboarding() {

    _hasSeenOnboarding = true;

    notifyListeners();
  }


  // ============================================================
  // LOGOUT
  // ============================================================

  void logout() {

    _isLoggedIn = false;

    _user = null;

    notifyListeners();
  }


  // ============================================================
  // UPDATE USER
  // ============================================================

  void updateUser(
    UserModel updated,
  ) {

    _user = updated;

    notifyListeners();
  }
}


// ================================================================
// CONTACTS PROVIDER
// ================================================================

class ContactsProvider extends ChangeNotifier {

  List<ContactModel> _contacts = [];


  List<ContactModel> get contacts =>
      List.unmodifiable(_contacts);


  bool get hasMinContacts =>
      _contacts.length >= 2;


  void addContact(
    ContactModel contact,
  ) {

    _contacts = [
      ..._contacts,
      contact,
    ];

    notifyListeners();
  }


  void removeContact(
    String id,
  ) {

    _contacts = _contacts
        .where(
          (contact) => contact.id != id,
        )
        .toList();

    notifyListeners();
  }


  void updateContact(
    ContactModel updated,
  ) {

    _contacts = _contacts
        .map(
          (contact) =>
              contact.id == updated.id
                  ? updated
                  : contact,
        )
        .toList();

    notifyListeners();
  }
}


// ================================================================
// SOS PROVIDER
// ================================================================

class SosProvider extends ChangeNotifier {

  bool _isActive = false;

  bool _isCounting = false;

  int _countdown = 5;

  bool _locationSharing = false;


  bool get isActive => _isActive;

  bool get isCounting => _isCounting;

  int get countdown => _countdown;

  bool get locationSharing =>
      _locationSharing;


  void startCountdown() {

    _isCounting = true;

    _countdown = 5;

    notifyListeners();
  }


  void tickCountdown() {

    if (_countdown > 0) {

      _countdown--;

      notifyListeners();

    } else {

      _triggerSOS();
    }
  }


  void _triggerSOS() {

    _isCounting = false;

    _isActive = true;

    _locationSharing = true;

    notifyListeners();
  }


  void cancelCountdown() {

    _isCounting = false;

    _countdown = 5;

    notifyListeners();
  }


  void deactivateSOS() {

    _isActive = false;

    _locationSharing = false;

    notifyListeners();
  }


  void toggleLocationSharing() {

    _locationSharing =
        !_locationSharing;

    notifyListeners();
  }
}


// ================================================================
// ALERTS PROVIDER
// ================================================================

class AlertsProvider extends ChangeNotifier {

  List<AlertModel> _alerts =
      AlertModel.dummyList;


  List<AlertModel> get alerts =>
      List.unmodifiable(_alerts);


  int get activeCount =>
      _alerts
          .where(
            (alert) =>
                alert.status ==
                AlertStatus.active,
          )
          .length;


  void addAlert(
    AlertModel alert,
  ) {

    _alerts = [
      alert,
      ..._alerts,
    ];

    notifyListeners();
  }


  void resolveAlert(
    String id,
  ) {

    _alerts = _alerts.map(
      (alert) {

        if (alert.id == id) {

          return AlertModel(
            id: alert.id,
            type: alert.type,
            status:
                AlertStatus.resolved,
            triggeredAt:
                alert.triggeredAt,
            location:
                alert.location,
            note:
                alert.note,
            notifiedContacts:
                alert.notifiedContacts,
          );
        }

        return alert;
      },
    ).toList();

    notifyListeners();
  }
}


// ================================================================
// SETTINGS PROVIDER
// ================================================================

class SettingsProvider extends ChangeNotifier {

  bool _shakeToSOS = true;

  bool _locationTracking = true;

  bool _fakeCallEnabled = true;

  bool _nightModeAlerts = false;

  bool _biometricLock = true;

  bool _liveTracking = false;


  bool get shakeToSOS =>
      _shakeToSOS;

  bool get locationTracking =>
      _locationTracking;

  bool get fakeCallEnabled =>
      _fakeCallEnabled;

  bool get nightModeAlerts =>
      _nightModeAlerts;

  bool get biometricLock =>
      _biometricLock;

  bool get liveTracking =>
      _liveTracking;


  void toggle(
    String key,
  ) {

    switch (key) {

      case 'shakeToSOS':
        _shakeToSOS =
            !_shakeToSOS;
        break;

      case 'locationTracking':
        _locationTracking =
            !_locationTracking;
        break;

      case 'fakeCallEnabled':
        _fakeCallEnabled =
            !_fakeCallEnabled;
        break;

      case 'nightModeAlerts':
        _nightModeAlerts =
            !_nightModeAlerts;
        break;

      case 'biometricLock':
        _biometricLock =
            !_biometricLock;
        break;

      case 'liveTracking':
        _liveTracking =
            !_liveTracking;
        break;
    }

    notifyListeners();
  }
}