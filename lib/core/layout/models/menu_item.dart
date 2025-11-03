import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

class MenuItem extends Equatable {
  final IconData icon;
  final IconData activeIcon;
  final String title;
  final String route;
  final List<MenuItem>? children;
  final bool isVisible;
  final bool isEnabled;
  final bool isExpanded;

  const MenuItem({
    required this.icon,
    required this.activeIcon,
    required this.title,
    required this.route,
    this.children,
    this.isVisible = true,
    this.isEnabled = true,
    this.isExpanded = false,
  });

  MenuItem copyWith({
    IconData? icon,
    IconData? activeIcon,
    String? title,
    String? route,
    List<MenuItem>? children,
    bool? isVisible,
    bool? isEnabled,
    bool? isExpanded,
  }) {
    return MenuItem(
      icon: icon ?? this.icon,
      activeIcon: activeIcon ?? this.activeIcon,
      title: title ?? this.title,
      route: route ?? this.route,
      children: children ?? this.children,
      isVisible: isVisible ?? this.isVisible,
      isEnabled: isEnabled ?? this.isEnabled,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }

  @override
  List<Object?> get props => [
        icon,
        activeIcon,
        title,
        route,
        children,
        isVisible,
        isEnabled,
        isExpanded,
      ];
} 