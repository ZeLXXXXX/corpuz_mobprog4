import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/screens/home_screen.dart';
import 'package:corpuz_comprog1/screens/newsfeed_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: appName,
          theme: ThemeData(
            scaffoldBackgroundColor: lightCream,
            fontFamily: 'Frutiger',
            colorScheme: ColorScheme.fromSeed(
              seedColor: gardenGreen,
              primary: gardenGreen,
              secondary: darkBrown,
              surface: lightCream,
              brightness: Brightness.light,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsfeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
