import 'package:flutter/material.dart';
import 'pages/pager.dart';
import 'utils/routes.dart';
import 'pages/home_page.dart';


void main() {
  runApp(const LostAndFoundApp());
}

class LostAndFoundApp extends StatelessWidget {
  const LostAndFoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lost & Found',
      initialRoute: AppRoutes.pager,
      routes: {
        AppRoutes.pager: (context) => const Pager(),
        AppRoutes.home: (context) => const HomePage(),
      },
    );

  }
}
