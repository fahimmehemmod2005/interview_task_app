import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interview_task_app/core/constant/app_colors.dart';
import 'package:interview_task_app/core/constant/app_icons.dart';
import '../widgets/house_card.dart';
import '../widgets/near_from.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: true,
        bottom: true,
        child: SingleChildScrollView(
          padding: .only(top: 20, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Location',
                        style: GoogleFonts.raleway(
                          fontSize: 12.sp,
                          fontWeight: .w400,
                          color: AppColors.grey300,
                        ),
                      ),
                      8.verticalSpace,
                      Row(
                        crossAxisAlignment: .center,
                        children: [
                          Text(
                            'Jakarta',
                            style: GoogleFonts.raleway(
                              fontSize: 20.sp,
                              fontWeight: .w500,
                              color: AppColors.black,
                            ),
                          ),
                          3.horizontalSpace,
                          SvgPicture.asset(
                            AppIcons.arrowDown,
                            colorFilter: const .mode(AppColors.grey300, .srcIn),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SvgPicture.asset(AppIcons.notification),
                ],
              ),
              22.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      cursorColor: Colors.black87,
                      style: GoogleFonts.raleway(
                        fontSize: 12.sp,
                        fontWeight: .w400,
                        color: AppColors.black,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset(AppIcons.search),
                        ),
                        hintText: 'Search address, or near you',
                        hintStyle: GoogleFonts.raleway(
                          fontSize: 12.sp,
                          fontWeight: .w400,
                          color: AppColors.grey500,
                        ),
                        filled: true,
                        fillColor: AppColors.fillColor,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: .circular(10.r),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: .circular(10.r),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                      ),
                    ),
                  ),
                  8.horizontalSpace,
                  Container(
                    padding: .all(12.r),
                    decoration: BoxDecoration(
                      borderRadius: .circular(10.r),
                      gradient: AppColors.blueLinear,
                    ),
                    child: SvgPicture.asset(AppIcons.filter),
                  ),
                ],
              ),
              10.verticalSpace,
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Container(
                    padding: .symmetric(vertical: 10.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                      borderRadius: .circular(10.r),
                      gradient: AppColors.blueLinear,
                    ),
                    child: Text(
                      'House',
                      style: GoogleFonts.raleway(
                        fontSize: 12.sp,
                        fontWeight: .w400,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  Text(
                    'Apartment',
                    style: GoogleFonts.raleway(
                      fontSize: 12.sp,
                      fontWeight: .w400,
                      color: AppColors.grey500,
                    ),
                  ),
                  Text(
                    'Hotel',
                    style: GoogleFonts.raleway(
                      fontSize: 12.sp,
                      fontWeight: .w400,
                      color: AppColors.grey500,
                    ),
                  ),
                  Text(
                    'Villa',
                    style: GoogleFonts.raleway(
                      fontSize: 12.sp,
                      fontWeight: .w400,
                      color: AppColors.grey500,
                    ),
                  ),
                ],
              ),
              32.verticalSpace,
              NearFromCard(),
              32.verticalSpace,
              houseCard(),
              10.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
