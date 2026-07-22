import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:interview_task_app/presentation/screens/home/view/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      ensureScreenSize: true,
      splitScreenMode: true,
      designSize: const Size(375, 812),
      builder: (_, child) => MaterialApp(
        title: 'Interview Task App',
        debugShowCheckedModeBanner: false,
        home: MainDrawer(),
      ),
    );
  }
}
