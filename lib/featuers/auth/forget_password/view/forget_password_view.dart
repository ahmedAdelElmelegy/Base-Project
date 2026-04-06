import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_functions.dart';
import 'package:base_project/common/base/base_model.dart';
import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';
import 'package:base_project/common/widgets/default_app_bar.dart';
import 'package:base_project/common/widgets/default_button_widget.dart';
import 'package:base_project/common/widgets/default_form_field.dart';
import 'package:base_project/featuers/auth/forget_password/bloc/forget_password_cubit.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:base_project/featuers/auth/login/view/widgets/auth_logo_widget.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({
    super.key,
  });

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  late ForgetPasswordCubit _forgetPasswordBloc;
  final String _countryCode = '+20';

  @override
  void dispose() {
    super.dispose();
    _phoneController.dispose();
    _formKey.currentState?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(),
      child: Builder(builder: (context) {
        _forgetPasswordBloc = context.read<ForgetPasswordCubit>();
        return Scaffold(
          appBar: DefaultAppBar(height: 0,),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                  14.w, MediaQuery.sizeOf(context).height * .06, 14.w, 12.h),
              children: [
                SizedBox(
                  height: 16.h,
                ),
                const AuthLogoWidget(),
                SizedBox(
                  height: 24.h,
                ),
                Text(
                  AppStrings.forgotPassword.tr(),
                  style:
                      getBoldStyle(fontSize: 20.sp, color: ColorManager.black),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 6.h,
                ),
                Text(
                  AppStrings.enterYourPhoneNumber.tr(),
                  style: getRegularStyle(
                      fontSize: 12.sp, color: ColorManager.textColor),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 18.h,
                ),
                DefaultFormField(
                  keyboardType: TextInputType.emailAddress,
                  noBorder: false,
                  controller: _phoneController,
                  fillColor: ColorManager.fillColor,
                  borderColor: ColorManager.greyBorder,
                  hintText: AppStrings.email.tr(),
                  title: AppStrings.email.tr(),
                  // suffixIcon: CountryCodePicker(
                  //   padding: EdgeInsets.all(2.r),
                  //   onChanged: (value) {
                  //     if (value.dialCode != null) {
                  //       _countryCode = value.dialCode!;
                  //     }
                  //   },
                  //   // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
                  //   initialSelection: 'EG',
                  //   favorite: const ['EG', 'SA'],
                  //   // optional. Shows only country name and flag
                  //   showCountryOnly: false,
                  //   // optional. Shows only country name and flag when popup is closed.
                  //   showOnlyCountryWhenClosed: false,
                  //   // optional. aligns the flag and the Text left
                  //   alignLeft: false,
                  //   dialogTextStyle: getBoldStyle(
                  //       fontSize: 13.sp, color: ColorManager.black),
                  //   showDropDownButton: true,
                  // ),
                ),
                SizedBox(
                  height: 18.h,
                ),
                _activeAccountContent(),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _activeAccountContent() {
    return BlocConsumer<ForgetPasswordCubit, BaseState<BaseModel>>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == Status.failure) {
          context.push(AppRouters.verifyOtp,extra: {
            // "email": _emailController.text.trim(),
            "phone": _countryCode + _phoneController.text.trim(),
            "isForgetPassword": true
          });
          AppFunctions.showsToast(
              state.errorMessage ?? '', ColorManager.red, context);
        }
        if (state.status == Status.success) {
          context.push(AppRouters.verifyOtp,extra: {
            // "email": _emailController.text.trim(),
            "phone": _countryCode + _phoneController.text.trim(),
            "isForgetPassword": true
          });
        }
      },
      builder: (context, state) {
        return DefaultButtonWidget(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              _forgetPasswordBloc
                  .forgetPassword(_phoneController.text.trim());
                  // .forgetPassword(_countryCode + _emailController.text.trim());
            }
          },
          text: AppStrings.sendCode.tr(),
          color: ColorManager.primary,
          textColor: ColorManager.white,
          borderColor: Colors.transparent,
          isLoading: state.status == Status.loading,
        );
      },
    );
  }
}
