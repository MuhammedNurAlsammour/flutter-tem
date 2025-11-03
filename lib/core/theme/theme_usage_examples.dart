import 'package:flutter/material.dart';

import 'app_theme.dart';
  import 'theme_helper.dart';
import 'theme_mixin.dart';

/// Example 1: Using ThemeHelper in any widget
class ExampleWidget1 extends StatelessWidget {
  const ExampleWidget1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.backgroundColor, // استخدام extension
      child: Text(
        'Hello World',
        style: TextStyle(
          color: context.primaryColor, // استخدام extension
        ),
      ),
    );
  }
}

/// Example 2: Using ThemeMixin in StatefulWidget
class ExampleWidget2 extends StatefulWidget {
  const ExampleWidget2({super.key});

  @override
  State<ExampleWidget2> createState() => _ExampleWidget2State();
}

class _ExampleWidget2State extends State<ExampleWidget2> with ThemeMixin {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: colors.background, // استخدام mixin
      child: Text(
        'Hello World',
        style: TextStyle(
          color: colors.primary, // استخدام mixin
        ),
      ),
    );
  }
}

/// Example 3: Using ThemeBuilder
class ExampleWidget3 extends StatelessWidget {
  const ExampleWidget3({super.key});

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      builder: (context, theme, colors) {
        return Container(
          color: colors.background,
          child: Text(
            'Hello World',
            style: TextStyle(
              color: colors.primary,
            ),
          ),
        );
      },
    );
  }
}

/// Example 4: Using ThemeConsumer
class ExampleWidget4 extends StatelessWidget {
  const ExampleWidget4({super.key});

  @override
  Widget build(BuildContext context) {
    return ThemeConsumer(
      builder: (context, colors) {
        return Container(
          color: colors.background,
          child: Text(
            'Hello World',
            style: TextStyle(
              color: colors.primary,
            ),
          ),
        );
      },
    );
  }
}

/// Example 5: Using ThemeHelper directly
class ExampleWidget5 extends StatelessWidget {
  const ExampleWidget5({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: themeHelper.backgroundColor, // استخدام helper مباشرة
      child: Text(
        'Hello World',
        style: TextStyle(
          color: themeHelper.primaryColor, // استخدام helper مباشرة
        ),
      ),
    );
  }
}

/// Example 6: Complete page example
class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> with ThemeMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        title: Text(
          'Example Page',
          style: TextStyle(
            color: colors.onSurface,
          ),
        ),
        actions: [
          IconButton(
            onPressed: toggleTheme, // استخدام mixin method
            icon: Icon(
              currentTheme == AppTheme.lightTheme ? Icons.light_mode : Icons.dark_mode,
              color: colors.accent,
            ),
          ),
        ],
      ),
      body: Container(
        color: colors.background,
        child: Column(
          children: [
            // Using colors directly
            Container(
              color: colors.surface,
              child: Text(
                'Surface Color',
                style: TextStyle(
                  color: colors.onSurface,
                ),
              ),
            ),

            // Using theme data
            Container(
              color: themeData.primaryColor,
              child: Text(
                'Primary Color',
                style: themeData.textTheme.titleLarge,
              ),
            ),

            // Using context extension
            Container(
              color: context.accentColor,
              child: Text(
                'Accent Color',
                style: TextStyle(
                  color: context.backgroundColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Example 7: Custom widget with theme
class CustomThemedWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const CustomThemedWidget({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeConsumer(
      builder: (context, colors) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              title,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }
}
