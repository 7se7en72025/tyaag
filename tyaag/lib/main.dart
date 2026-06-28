import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tyaag/core/theme/app_theme.dart';
import 'package:tyaag/core/router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const TyaagApp());
}

class TyaagApp extends StatelessWidget {
  const TyaagApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Tyaag',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
