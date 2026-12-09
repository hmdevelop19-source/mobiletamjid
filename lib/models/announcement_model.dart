import 'package:flutter/material.dart';

class AnnouncementModel {
  final int id;
  final String badge;
  final Color badgeColor;
  final Color badgeTextColor;
  final String title;
  final String description;
  final String dateOrTime;
  final String locationOrCode;
  final String actionLabel;
  final LinearGradient gradient;

  const AnnouncementModel({
    required this.id,
    required this.badge,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.title,
    required this.description,
    required this.dateOrTime,
    required this.locationOrCode,
    required this.actionLabel,
    required this.gradient,
  });
}
