import 'package:chatboxapp/core/extensions/theme_extension.dart';
import 'package:chatboxapp/provider.dart/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemModeSwitch extends StatelessWidget {
  const ThemModeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<ThemeProvider>(
          context,
          listen: false,
        ).changeMode(!context.isDark);
      },

      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.light_mode),
      ),
    );
  }
}
