import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_icons.dart';
import '../../../../core/constant/app_images.dart';

class houseCard extends StatelessWidget {
  const houseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'Best for you',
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
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: .zero,
          itemCount: 5,
          separatorBuilder: (context, index) => 24.verticalSpace,
          itemBuilder: (context, index) => Row(
            children: [
              Container(
                height: 70.h,
                width: 74.w,
                decoration: BoxDecoration(
                  borderRadius: .circular(15.r),
                  image: DecorationImage(
                    image: AssetImage(AppImages.plot),
                    fit: .cover,
                  ),
                ),
              ),
              20.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Orchad House',
                      style: GoogleFonts.raleway(
                        fontSize: 16.sp,
                        fontWeight: .w500,
                        color: AppColors.black,
                      ),
                    ),
                    Text(
                      'Rp. 2.500.000.000 / Year',
                      style: GoogleFonts.raleway(
                        fontSize: 12.sp,
                        fontWeight: .w400,
                        color: AppColors.blue,
                      ),
                    ),
                    Row(
                      children: [
                        _houseFeatures(AppIcons.bed, '6 bedroom'),
                        10.horizontalSpace,
                        _houseFeatures(AppIcons.bath, '4 bedroom'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _houseFeatures(String icon, String data) => Row(
  children: [
    SvgPicture.asset(icon),
    5.horizontalSpace,
    Text(
      data,
      style: GoogleFonts.raleway(
        fontSize: 12.sp,
        fontWeight: .w400,
        color: AppColors.grey500,
      ),
    ),
  ],
);
