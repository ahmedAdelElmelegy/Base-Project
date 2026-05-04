import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_functions.dart';
import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';
import 'package:base_project/common/widgets/custom_shimmer_widget.dart';
import 'package:base_project/common/widgets/default_app_bar.dart';
import 'package:base_project/common/widgets/default_button_widget.dart';
import 'package:base_project/common/widgets/default_dropdown_menu_widget.dart';
import 'package:base_project/common/widgets/default_form_field.dart';
import 'package:base_project/common/widgets/default_pick_files_widget.dart';
import 'package:base_project/common/widgets/default_radio_button.dart';
import 'package:base_project/featuers/auth/signup/cubit/country_and_city_cubit/country_and_city_cubit.dart';
import 'package:base_project/featuers/auth/signup/cubit/signup_cubit/signup_cubit.dart';
import 'package:base_project/featuers/auth/signup/models/signup_model.dart';
import 'package:base_project/featuers/auth/signup/models/countries_cities_model.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpView extends StatefulWidget {
  final bool isBuyer;
  const SignUpView({super.key, this.isBuyer = false});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _birthYearController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _teacherOverviewController =
      TextEditingController();
  final TextEditingController _childCodeController = TextEditingController();
  CountryModel? _selectedCountry;
  CityModel? _selectedCity;

  String? _selectedImagePath;
  String _countryCode = '+20';
  UserRole? _userRole;

  @override
  void dispose() {
    super.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    _fullNameController.dispose();
    _birthYearController.dispose();
    _confirmPasswordController.dispose();
    _teacherOverviewController.dispose();
    _childCodeController.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.isBuyer) _userRole = UserRole.buyer;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(height: 0),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ColorManager.white, ColorManager.bg],
          ),
        ),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              14.w,
              MediaQuery.sizeOf(context).height * .02,
              14.w,
              16.h,
            ),
            children: [
              _image(),
              SizedBox(height: 14.h),
              Text(
                AppStrings.signup.tr(),
                style: getBoldStyle(
                  fontSize: 18.sp,
                  color: ColorManager.textColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 4.h),
              Text(
                AppStrings.enterEmailAndPass.tr(),
                style: getRegularStyle(
                  fontSize: 12.sp,
                  color: ColorManager.greyTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15.h),
              _chooseUserType(),
              SizedBox(height: 14.h),
              DefaultFormField(
                noBorder: false,
                controller: _fullNameController,
                // fillColor: ColorManager.fillColor,
                borderColor: ColorManager.greyBorder,
                hintText: AppStrings.fullName.tr(),
                title: AppStrings.fullName.tr(),
              ),
              SizedBox(height: 12.h),
              DefaultFormField(
                noBorder: false,
                controller: _emailController,
                // fillColor: ColorManager.fillColor,
                borderColor: ColorManager.greyBorder,
                hintText: AppStrings.emailAddress.tr(),
                title: AppStrings.emailAddress.tr(),
              ),
              SizedBox(height: 12.h),
              DefaultFormField(
                noBorder: false,
                controller: _phoneController,
                // fillColor: ColorManager.fillColor,
                borderColor: ColorManager.greyBorder,
                hintText: AppStrings.phoneNumber.tr(),
                title: AppStrings.phoneNumber.tr(),
                prefixIcon: CountryCodePicker(
                  padding: EdgeInsets.zero,
                  margin: EdgeInsets.zero,

                  onChanged: (value) {
                    if (value.dialCode != null) _countryCode = value.dialCode!;
                  },
                  initialSelection: 'EG',
                  favorite: const ['EG', 'SA'],
                  showCountryOnly: false,
                  showOnlyCountryWhenClosed: false,
                  alignLeft: false,
                  dialogTextStyle: getBoldStyle(
                    fontSize: 13.sp,
                    color: ColorManager.black,
                  ),
                  showDropDownButton: true,
                ),
              ),
              SizedBox(height: 12.h),
              // _countriesAndCitiesWidget(),
              // SizedBox(
              //   height: 16.h,
              // ),
              DefaultFormField(
                noBorder: false,
                controller: _passwordController,
                // fillColor: ColorManager.fillColor,
                borderColor: ColorManager.greyBorder,
                // prefixIconPath: IconAssets.lock,
                hintText: AppStrings.password.tr(),
                title: AppStrings.password.tr(),
                obscureText: true,
              ),
              SizedBox(height: 12.h),
              DefaultFormField(
                noBorder: false,
                controller: _confirmPasswordController,
                // fillColor: ColorManager.fillColor,
                borderColor: ColorManager.greyBorder,
                // prefixIconPath: IconAssets.lock,
                hintText: AppStrings.confirmPasswordHint.tr(),
                title: AppStrings.confirmPassword.tr(),
                obscureText: true,
              ),
              SizedBox(height: 10.h),
              _terms(),
              SizedBox(height: 30.h),
              _signupButton(context),
              SizedBox(height: 20.h),
              _loginWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _image() {
    return DefaultPickFilesWidget(
      imagesOnly: true,
      isSingle: true,
      title: AppStrings.photo.tr(),
      onPicked: (filesPaths, filesNames) {
        _selectedImagePath = filesPaths.first;
      },
      isCircle: true,
    );
  }

  StatefulBuilder _chooseUserType() {
    return StatefulBuilder(
      builder: (context, setState) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: DefaultRadioButton(
                selected: _userRole == UserRole.buyer,
                title: AppStrings.buyer.tr(),
                onTap: () {
                  _userRole = UserRole.buyer;
                  setState(() {});
                },
                containerBorderColor: ColorManager.greyBorder,
                backgroundColor: _userRole == UserRole.buyer
                    ? ColorManager.primary
                    : ColorManager.white,
                borderColor: _userRole == UserRole.buyer
                    ? ColorManager.white
                    : ColorManager.grey,
                fillColor: _userRole == UserRole.buyer
                    ? ColorManager.white
                    : null,
                titleStyle: getRegularStyle(
                  fontSize: 14.sp,
                  color: _userRole == UserRole.buyer
                      ? ColorManager.white
                      : ColorManager.black,
                ),
              ),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: DefaultRadioButton(
                selected: _userRole == UserRole.seller,
                title: AppStrings.seller.tr(),
                onTap: () {
                  _userRole = UserRole.seller;
                  setState(() {});
                },
                containerBorderColor: ColorManager.greyBorder,
                backgroundColor: _userRole == UserRole.seller
                    ? ColorManager.primary
                    : ColorManager.white,
                borderColor: _userRole == UserRole.seller
                    ? ColorManager.white
                    : ColorManager.grey,
                fillColor: _userRole == UserRole.seller
                    ? ColorManager.white
                    : null,
                titleStyle: getRegularStyle(
                  fontSize: 14.sp,
                  color: _userRole == UserRole.seller
                      ? ColorManager.white
                      : ColorManager.black,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _signupButton(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: BlocConsumer<SignupCubit, BaseState<SignupModel>>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == Status.failure) {
            AppFunctions.showsToast(
              state.errorMessage ?? '',
              ColorManager.red,
              context,
            );
          }
          if (state.status == Status.success) {
            context.go(
              AppRouters.verifyOtp,
              extra: {
                'phone': (state.data?.user?.phone ?? ''),
                'isForgetPassword': false,
              },
            );
          }
        },
        builder: (context, state) {
          return DefaultButtonWidget(
            onPressed: () {
              if (_userRole == null) {
                AppFunctions.showsToast(
                  AppStrings.chooseUserType.tr(),
                  ColorManager.red,
                  context,
                );
              }
              if ((_formKey.currentState?.validate() ?? false) &&
                  (_userRole != null)) {
                context.read<SignupCubit>().signup(
                  name: _fullNameController.text.trim(),
                  email: _emailController.text.trim(),
                  phone: _countryCode + _phoneController.text.trim(),
                  password: _passwordController.text.trim(),
                  passwordConfirmation: _confirmPasswordController.text.trim(),
                  imagePath: _selectedImagePath,
                  cityId: _selectedCity?.id,
                  countryId: _selectedCountry?.id,
                  userRole: _userRole!,
                );
              }
            },
            text: AppStrings.signupNow.tr(),
            color: ColorManager.primary,
            textColor: ColorManager.white,
            isLoading: state.status == Status.loading,
          );
        },
      ),
    );
  }

  Widget _loginWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.alreadyHaveAccount.tr(),
          style: getLightStyle(fontSize: 12.sp, color: ColorManager.textColor),
        ),
        SizedBox(width: 3.w),
        InkWell(
          onTap: () {
            context.push(AppRouters.login);
          },
          child: Text(
            AppStrings.login.tr(),
            style: getSemiBoldStyle(
              fontSize: 13.sp,
              color: ColorManager.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _terms() {
    return Wrap(
      children: [
        Text(
          AppStrings.byCreatingAccountYouAgreeWith.tr(),
          style: getLightStyle(fontSize: 10.sp, color: ColorManager.textColor),
        ),
        SizedBox(width: 3.w),
        InkWell(
          onTap: () {
            // AppFunctions.navigateTo(
            //     context, const PrivacyPolicyView(infoType: InfoType.terms));
          },
          child: Text(
            AppStrings.terms.tr(),
            style: getBoldStyle(fontSize: 11.sp, color: ColorManager.primary),
          ),
        ),
      ],
    );
  }

  countriesAndCitiesWidget() {
    return BlocProvider(
      create: (context) => CountriesCitiesCubit()..getCountriesCities(),
      child: BlocBuilder<CountriesCitiesCubit, BaseState<CountriesCitiesModel>>(
        buildWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) {
          if (state.status == Status.loading ||
              state.status == Status.initial) {
            return const CustomShimmerWidget();
          } else if (state.status == Status.success) {
            return StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    DefaultDropdownMenuWidget<CountryModel>(
                      onSelected: (value) {
                        setState(() {
                          _selectedCountry = value;
                          if (_selectedCity != null) _selectedCity = null;
                        });
                      },
                      items: state.data?.data ?? [],
                      hintText: AppStrings.selectCountry.tr(),
                      selectedValue: _selectedCountry,
                      title: AppStrings.country.tr(),
                      optionTitle: (item) => item?.name ?? '',
                      searchOptionTitle: (item) => item?.name ?? '',
                    ),
                    if (_selectedCountry != null) SizedBox(height: 10.h),
                    if (_selectedCountry != null)
                      DefaultDropdownMenuWidget<CityModel>(
                        onSelected: (value) {
                          setState(() {
                            _selectedCity = value;
                          });
                        },
                        items: _selectedCountry?.cities ?? [],
                        title: AppStrings.city.tr(),
                        hintText: AppStrings.selectCity.tr(),
                        selectedValue: _selectedCity,
                        optionTitle: (item) => item?.name ?? '',
                        searchOptionTitle: (item) => item?.name ?? '',
                      ),
                  ],
                );
              },
            );
          } else {
            return InkWell(
              onTap: () =>
                  context.read<CountriesCitiesCubit>().getCountriesCities(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Text(state.errorMessage!)),
                  SizedBox(width: 5.w),
                  const Icon(Icons.refresh, color: ColorManager.primary),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
