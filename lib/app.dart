import 'package:flutter/material.dart';
import 'routes/app_router.dart';

class ZhejiApp extends StatelessWidget {
  const ZhejiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '辙迹',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 255, 255, 255),
          primary: const Color.fromARGB(255, 255, 255, 255),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        fontFamily: 'NotoSansSC',
      ),
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRouter.main,
    );
  }
}
