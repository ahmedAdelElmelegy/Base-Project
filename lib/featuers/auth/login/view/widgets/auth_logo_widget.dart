import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:base_project/common/resources/assets_manager.dart';
import 'package:base_project/common/resources/color_manager.dart';

class AuthLogoWidget extends StatefulWidget {
  const AuthLogoWidget({super.key});

  @override
  State<AuthLogoWidget> createState() => _AuthLogoWidgetState();
}

class _AuthLogoWidgetState extends State<AuthLogoWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: ColorManager.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: ColorManager.primary.withValues(alpha: 0.08),
            blurRadius: 12.r,
            spreadRadius: 5.r,
          ),
        ],
      ),
      child: Image.asset(ImageAssets.logo,height: 100.w,width: 100.w,),
    );
  }
}
