import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_functions.dart';
import 'package:base_project/common/base/base_model.dart';
import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';
import 'package:base_project/common/widgets/default_button_widget.dart';
import 'package:base_project/common/widgets/default_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:base_project/featuers/auth/login/view/widgets/auth_logo_widget.dart';
import 'package:base_project/featuers/auth/reset_password/bloc/reset_password_cubit.dart';

class ResetPasswordView extends StatefulWidget {
  final String email;
  // final String otp;
  const ResetPasswordView({super.key, required this.email,
    // required this.otp
  });

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();


  @override
  void dispose() {
    super.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.fromLTRB(14.w, MediaQuery.sizeOf(context).height*.06, 14.w, 12.h),
          children: [
            SizedBox(height: 16.h,),
            const AuthLogoWidget(),
            SizedBox(height: 24.h,),
            Text(AppStrings.resetPassword.tr(), style: getBoldStyle(fontSize: 20.sp, color: ColorManager.black),textAlign: TextAlign.center,),
            SizedBox(height: 5.h,),
            Text(AppStrings.yourNewPasswordMustBeDifferent.tr(), style: getRegularStyle(fontSize: 12.sp, color: ColorManager.textColor),textAlign: TextAlign.center,),
            SizedBox(height: 18.h,),
            DefaultFormField(
              noBorder: false,
              controller: _passwordController,
              fillColor: ColorManager.fillColor,
              borderColor: ColorManager.greyBorder,
              // prefixIconPath: IconAssets.lock,
              hintText: AppStrings.newPassword.tr(),
              title: AppStrings.newPassword.tr(),
              obscureText: true,
            ),
            SizedBox(height: 12.h,),
            DefaultFormField(
              noBorder: false,
              controller: _confirmPasswordController,
              fillColor: ColorManager.fillColor,
              borderColor: ColorManager.greyBorder,
              // prefixIconPath: IconAssets.lock,
              hintText: AppStrings.newPasswordConfirmation.tr(),
              title: AppStrings.newPasswordConfirmation.tr(),
              obscureText: true,
            ),
            SizedBox(height: 18.h,),
            _resetPasswordButton(context),
          ],
        ),
      ),
    );
  }

  Widget _resetPasswordButton(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordCubit(),
      child: BlocConsumer<ResetPasswordCubit, BaseState<BaseModel>>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if(state.status == Status.failure){
            AppFunctions.showsToast(state.errorMessage!, ColorManager.red, context);
          }
          if(state.status == Status.success){
            AppFunctions.showsToast(state.data?.message??'', ColorManager.successGreen, context);
            context.go(AppRouters.login);
          }
        },
        builder: (context, state) {

          return DefaultButtonWidget.arrowIcon(
            onPressed: () {
              if(_formKey.currentState?.validate()??false) {
                context.read<ResetPasswordCubit>().resetPassword(
                    widget.email,
                    _passwordController.text.trim(),
                    _confirmPasswordController.text.trim(),
                    // widget.otp,
                );
              }
            },
            text: AppStrings.save.tr(),
            color: ColorManager.primary,
            textColor: ColorManager.white,
            fontSize: 13.sp,
            isLoading: state.status== Status.loading,
            radius: 10.r,
          );
        },
      ),
    );
  }
}
