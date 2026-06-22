import 'package:flutter/material.dart';

class ProfileItem {
  final String title;
  final String? subtitle;
  final IconData icon;

  ProfileItem({required this.title, this.subtitle, required this.icon});
}