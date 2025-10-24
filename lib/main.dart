import 'package:chatboxapp/core/router.dart';
import 'package:chatboxapp/core/theme/theme.dart';
import 'package:chatboxapp/provider.dart/provider.dart';
import 'package:chatboxapp/provider.dart/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(providers: AppProviders().providers, child: ChatboxRoot()),
  );
}

class ChatboxRoot extends StatelessWidget {
  const ChatboxRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Chat Box",
      routes: AppRouter().route,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      themeMode: Provider.of<ThemeProvider>(context).themeMode,
      initialRoute: "splash",
    );
  }
}
