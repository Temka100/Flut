import 'package:flutter/material.dart';

class Antivirus {
  final int id;
  final String name;
  final String description;
  final String image;
  final IconData icon;

  const Antivirus({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.icon,
  });
}
