// lib/models/alert_model.dart

// ignore_for_file: constant_identifier_names

enum AlertType { sos, fake_call, safe_walk, check_in }

enum AlertStatus { active, resolved, dismissed }

class AlertModel {
  final String id;
  final AlertType type;
  final AlertStatus status;
  final DateTime triggeredAt;
  final String location;
  final String? note;
  final List<String> notifiedContacts;

  const AlertModel({
    required this.id,
    required this.type,
    required this.status,
    required this.triggeredAt,
    required this.location,
    this.note,
    required this.notifiedContacts,
  });

  String get typeLabel {
    switch (type) {
      case AlertType.sos:
        return 'SOS Alert';
      case AlertType.fake_call:
        return 'Fake Call';
      case AlertType.safe_walk:
        return 'Safe Walk';
      case AlertType.check_in:
        return 'Check-In';
    }
  }

  String get statusLabel {
    switch (status) {
      case AlertStatus.active:
        return 'Active';
      case AlertStatus.resolved:
        return 'Resolved';
      case AlertStatus.dismissed:
        return 'Dismissed';
    }
  }

  /// Dummy alert history
  static List<AlertModel> get dummyList => [
        AlertModel(
          id: 'a1',
          type: AlertType.sos,
          status: AlertStatus.resolved,
          triggeredAt: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
          location: 'MG Road, Bangalore',
          note: 'Auto-triggered by shake gesture',
          notifiedContacts: ['Anjali Sharma', 'Rahul Singh'],
        ),
        AlertModel(
          id: 'a2',
          type: AlertType.safe_walk,
          status: AlertStatus.resolved,
          triggeredAt: DateTime.now().subtract(const Duration(days: 5)),
          location: 'Koramangala, Bangalore',
          note: 'Walk from office to metro',
          notifiedContacts: ['Kavya Menon'],
        ),
        AlertModel(
          id: 'a3',
          type: AlertType.fake_call,
          status: AlertStatus.dismissed,
          triggeredAt: DateTime.now().subtract(const Duration(days: 8)),
          location: 'Indiranagar, Bangalore',
          notifiedContacts: [],
        ),
        AlertModel(
          id: 'a4',
          type: AlertType.check_in,
          status: AlertStatus.resolved,
          triggeredAt: DateTime.now().subtract(const Duration(days: 12)),
          location: 'Whitefield, Bangalore',
          note: 'Reached home safely',
          notifiedContacts: ['Anjali Sharma'],
        ),
        AlertModel(
          id: 'a5',
          type: AlertType.sos,
          status: AlertStatus.resolved,
          triggeredAt: DateTime.now().subtract(const Duration(days: 20)),
          location: 'Electronic City, Bangalore',
          notifiedContacts: ['Anjali Sharma', 'Rahul Singh', 'Kavya Menon'],
        ),
      ];
}
