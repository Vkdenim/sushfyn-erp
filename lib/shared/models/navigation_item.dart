import 'package:flutter/material.dart';

class NavigationItem {
  final String title;
  final IconData icon;
  final String route;
  final List<NavigationItem> children;

  const NavigationItem({
    required this.title,
    required this.icon,
    required this.route,
    this.children = const [],
  });

  bool get hasChildren => children.isNotEmpty;
}