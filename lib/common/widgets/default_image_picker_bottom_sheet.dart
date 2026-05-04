import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:base_project/common/resources/assets_manager.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';

class DefaultImagePickerBottomSheet extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  const DefaultImagePickerBottomSheet({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.chooseImage.tr(),
          style: getBoldStyle(
            color: ColorManager.textColor,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: 30.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildPickerOption(
              icon: IconAssets.addImage,
              label: AppStrings.chooseFromGallry.tr(),
              onTap: onGalleryTap,
            ),
            _buildPickerOption(
              icon: IconAssets.camera,
              label: AppStrings.takeImage.tr(),
              onTap: onCameraTap,
            ),
          ],
        ),
        SizedBox(height: 20.h),
      ],
    );
  }

  Widget _buildPickerOption({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70.w,
            height: 70.w,
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              color: ColorManager.successGreen.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              icon,
              colorFilter: const ColorFilter.mode(
                ColorManager.successGreen,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            label,
            style: getMediumStyle(
              color: ColorManager.textColor,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}
