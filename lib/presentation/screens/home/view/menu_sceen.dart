import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interview_task_app/core/constant/app_colors.dart';
import 'package:interview_task_app/core/constant/app_icons.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blue,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const .only(top: 60),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              menuItem(AppIcons.home, "Home", isSelected: true),
              menuItem(AppIcons.profile, "Profile"),
              menuItem(AppIcons.location, "Nearby"),
              const Divider(color: Colors.white38),
              menuItem(AppIcons.bookmark, "Bookmark"),
              menuItem(AppIcons.notification1, "Notification"),
              menuItem(AppIcons.message, "Message"),
              const Divider(color: Colors.white38),
              menuItem(AppIcons.setting, "Setting"),
              menuItem(AppIcons.help, "Help"),
              menuItem(AppIcons.logout, "Logout"),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuItem(String icon, String title, {bool isSelected = false}) {
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: .only(
          topRight: .circular(20.r),
          bottomRight: .circular(20.r),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(icon),
          16.horizontalSpace,
          Text(
            title,
            style: GoogleFonts.raleway(
              color: isSelected ? AppColors.blue : Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
