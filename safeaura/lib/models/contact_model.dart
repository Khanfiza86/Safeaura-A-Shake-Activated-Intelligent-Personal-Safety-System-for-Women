// lib/models/contact_model.dart

import 'package:flutter/material.dart';

class ContactModel {
  final String id;
  final String name;
  final String phone;
  final String relationship;
  final Color avatarColor;
  final bool isNotified;

  const ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.relationship,
    required this.avatarColor,
    this.isNotified = true,
  });

  // SAFE initials getter
  String get initials {
    final parts = name.trim().split(' ');

    if (parts.isEmpty || parts[0].isEmpty) {
      return '?';
    }

    if (parts.length >= 2 && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }

    return parts[0][0].toUpperCase();
  }

  // Copy method
  ContactModel copyWith({
    String? name,
    String? phone,
    String? relationship,
    bool? isNotified,
  }) {
    return ContactModel(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      relationship: relationship ?? this.relationship,
      avatarColor: avatarColor,
      isNotified: isNotified ?? this.isNotified,
    );
  }

  // Dummy contact list
  static List<ContactModel> get dummyList => [
        const ContactModel(
          id: 'c1',
          name: 'Anjali Sharma',
          phone: '+91 98765 11111',
          relationship: 'Mother',
          avatarColor: Color(0xFF7F5AF0),
        ),
        const ContactModel(
          id: 'c2',
          name: 'Rahul Singh',
          phone: '+91 98765 22222',
          relationship: 'Brother',
          avatarColor: Color(0xFFFF6FA5),
        ),
        const ContactModel(
          id: 'c3',
          name: 'Kavya Menon',
          phone: '+91 98765 33333',
          relationship: 'Best Friend',
          avatarColor: Color(0xFF10B981),
        ),
      ];
}