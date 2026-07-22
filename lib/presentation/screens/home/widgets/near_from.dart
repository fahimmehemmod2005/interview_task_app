import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_icons.dart';
import '../../../../core/constant/app_images.dart';

class NearFromCard extends StatelessWidget {
  const NearFromCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'Near from you',
              style: GoogleFonts.raleway(
                fontSize: 16.sp,
                fontWeight: .w500,
                color: AppColors.black,
              ),
            ),
            Text(
              'See more',
              style: GoogleFonts.raleway(
                fontSize: 12.sp,
                fontWeight: .w500,
                color: AppColors.grey500,
              ),
            ),
          ],
        ),
        24.verticalSpace,
        SizedBox(
          height: 272.h,
          child: ListView.separated(
            padding: .zero,
            scrollDirection: .horizontal,
            itemCount: 5,
            separatorBuilder: (context, index) => 24.horizontalSpace,
            itemBuilder: (context, index) => Container(
              padding: .all(20.r),
              width: 210.w,
              decoration: BoxDecoration(
                borderRadius: .circular(20.r),
                image: DecorationImage(
                  image: AssetImage(AppImages.plot),
                  fit: .cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Align(
                    alignment: .topRight,
                    child: Container(
                      padding: .symmetric(horizontal: 10.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        borderRadius: .circular(20.0.r),
                        color: Colors.black26,
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          SvgPicture.asset(AppIcons.location),
                          4.horizontalSpace,
                          Text(
                            '1.8 km',
                            style: GoogleFonts.raleway(
                              fontSize: 12.sp,
                              fontWeight: .w400,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Dreamsville House',
                    style: GoogleFonts.raleway(
                      fontSize: 16.sp,
                      fontWeight: .w500,
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    'Jl. Sultan Iskandar Muda',
                    style: GoogleFonts.raleway(
                      fontSize: 12.sp,
                      fontWeight: .w400,
                      color: AppColors.white100,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
