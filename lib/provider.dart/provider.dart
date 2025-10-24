import 'package:chatboxapp/provider.dart/auth_provider.dart';
import 'package:chatboxapp/provider.dart/splash_provider.dart';
import 'package:chatboxapp/provider.dart/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AppProviders {
  List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
    ChangeNotifierProvider(create: (_) => SplashProvider()),
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    
  ];
}
