import 'dart:async';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_functions.dart';
import 'package:base_project/common/base/base_model.dart';
import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';
import 'package:base_project/common/widgets/default_app_bar.dart';
import 'package:base_project/featuers/auth/login/view/widgets/auth_logo_widget.dart';
import 'package:base_project/featuers/auth/verify_otp/bloc/resend_otp/resend_otp_cubit.dart';
import 'package:base_project/featuers/auth/verify_otp/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:pinput/pinput.dart';

const int _resendCooldownSeconds = 120;

class VerifyOtpView extends StatefulWidget {
  final String phone;
  final bool isForgetPassword;

  const VerifyOtpView({
    super.key,
    required this.phone,
    required this.isForgetPassword,
  });

  @override
  State<VerifyOtpView> createState() => _VerifyOtpViewState();
}

class _VerifyOtpViewState extends State<VerifyOtpView> {
  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _pinController = TextEditingController();
  late VerifyOtpCubit _verifyOtpCubit;
  late ResendOtpCubit _resendOtpCubit;
  String _otp = '';

  int _remainingSeconds = _resendCooldownSeconds;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _countdownTimer?.cancel();
    setState(() => _remainingSeconds = _resendCooldownSeconds);

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() => _remainingSeconds = 0);
        return;
      }
      setState(() => _remainingSeconds--);
    });
  }

  bool get _canResend => _remainingSeconds == 0;

  String get _formattedCountdown {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => VerifyOtpCubit()),
        BlocProvider(create: (_) => ResendOtpCubit()),
      ],
      child: Builder(
        builder: (context) {
          _verifyOtpCubit = context.read<VerifyOtpCubit>();
          _resendOtpCubit = context.read<ResendOtpCubit>();
          return Scaffold(
            backgroundColor: ColorManager.white,
            appBar: const DefaultAppBar(height: 0),
            body: Form(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 16.h),
                children: [
                  SizedBox(height: 24.h),
                  const AuthLogoWidget(),
                  SizedBox(height: 35.h),
                  _buildHeaderSection(),
                  SizedBox(height: 20.h),
                  _buildOtpField(context),
                  SizedBox(height: 20.h),
                  _buildVerifyListener(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      children: [
        Text(
          AppStrings.verifyCode.tr(),
          style: getBoldStyle(
            fontSize: 24.sp,
            color: ColorManager.blue,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),
        Text(
          AppStrings.enterTheCodeWeSentToYourPhone.tr(),
          style: getRegularStyle(
            fontSize: 14.sp,
            color: ColorManager.greyTextColor,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 6.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: ColorManager.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            widget.phone,
            style: getSemiBoldStyle(
              fontSize: 13.sp,
              color: ColorManager.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpField(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 56.h,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      textStyle: getMediumStyle(fontSize: 20.sp, color: ColorManager.primary),
      decoration: BoxDecoration(
        color: ColorManager.white,
        border: Border.all(color: ColorManager.greyBorder, width: 1.5),
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: ColorManager.primary.withValues(alpha: 0.04),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: ColorManager.primary),
      boxShadow: [
        BoxShadow(
          color: ColorManager.primary.withValues(alpha: 0.15),
          blurRadius: 16.r,
          offset: Offset(0, 4.h),
        ),
      ],
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: ColorManager.fillColor,
        border: Border.all(
          color: ColorManager.successGreen.withValues(alpha: 0.5),
        ),
      ),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        length: 6,
        keyboardType: TextInputType.number,
        controller: _pinController,
        defaultPinTheme: defaultPinTheme,
        focusedPinTheme: focusedPinTheme,
        submittedPinTheme: submittedPinTheme,
        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
        textInputAction: TextInputAction.done,
        showCursor: true,
        separatorBuilder: (index) => SizedBox(width: 10.w),
        validator: (value) =>
            (value?.isEmpty ?? true) ? AppStrings.textFieldError.tr() : null,
        onCompleted: (code) {
          _otp = code;
          _verifyOtpCubit.verifyOtp(
            widget.phone,
            code,
            widget.isForgetPassword,
          );
        },
      ),
    );
  }

  Widget _buildVerifyListener() {
    return BlocConsumer<VerifyOtpCubit, BaseState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == Status.failure) {
          AppFunctions.showsToast(
            state.errorMessage ?? '',
            ColorManager.red,
            context,
          );
        }
        if (state.status == Status.success) {
          if (widget.isForgetPassword) {
            context.push(
              AppRouters.resetPassword,
              extra: {
                'email': widget.phone,
                // 'otp': _otp,
              },
            );
          } else {
            context.go(AppRouters.btmNav, extra: {"refreshKey": UniqueKey()});
          }
        }
      },
      builder: (context, verifyState) {
        return BlocConsumer<ResendOtpCubit, BaseState<BaseModel>>(
          listenWhen: (prev, curr) => prev.status != curr.status,
          listener: (context, state) {
            if (state.status == Status.failure) {
              AppFunctions.showsToast(
                state.errorMessage ?? '',
                ColorManager.red,
                context,
              );
            }
            if (state.status == Status.success) {
              AppFunctions.showsToast(
                state.data?.message ?? '',
                ColorManager.successGreen,
                context,
              );
              _startCountdown();
            }
          },
          builder: (context, resendState) {
            return _buildResendSection(
              isLoading:
                  resendState.status == Status.loading ||
                  verifyState.status == Status.loading,
            );
          },
        );
      },
    );
  }

  Widget _buildResendSection({required bool isLoading}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: _canResend
          ? Center(
              child: InkWell(
                onTap: isLoading
                    ? null
                    : () => _resendOtpCubit.resendOtp(
                        widget.phone,
                        widget.isForgetPassword,
                      ),
                borderRadius: BorderRadius.circular(20.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  child: isLoading
                      ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: ColorManager.primary,
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.refresh_rounded,
                              color: ColorManager.primary,
                              size: 16.r,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              AppStrings.resendCode.tr(),
                              style: getMediumStyle(
                                fontSize: 13.sp,
                                color: ColorManager.primary,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.timer_outlined,
                  color: ColorManager.grey,
                  size: 18.r,
                ),
                SizedBox(width: 8.w),
                Text(
                  AppStrings.resendIn.tr(),
                  style: getRegularStyle(
                    fontSize: 12.sp,
                    color: ColorManager.greyTextColor,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  _formattedCountdown,
                  style: getBoldStyle(
                    fontSize: 13.sp,
                    color: ColorManager.primary,
                  ),
                ),
              ],
            ),
    );
  }
}
