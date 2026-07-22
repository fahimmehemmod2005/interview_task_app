import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:interview_task_app/core/constant/app_colors.dart';

import 'home_screen.dart';
import 'menu_sceen.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      menuScreen: const MenuScreen(),
      mainScreen: const HomeScreen(),
      borderRadius: 30.r,
      angle: 0,
      slideWidth: MediaQuery.of(context).size.width * .65,
      menuBackgroundColor: AppColors.blue,
      mainScreenScale: 0.15,
      mainScreenTapClose: true,
      moveMenuScreen: false,
    );
  }
}