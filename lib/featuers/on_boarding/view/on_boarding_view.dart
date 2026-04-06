import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_prefs.dart';
import 'package:base_project/app/di.dart';
import 'package:base_project/common/base/base_state.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/assets_manager.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/strings_manager.dart';
import 'package:base_project/common/resources/styles_manager.dart';
import 'package:base_project/common/widgets/default_button_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:base_project/featuers/on_boarding/cubit/on_boarding_cubit.dart';
import 'package:base_project/featuers/on_boarding/model/on_boarding_model.dart';
import 'package:base_project/featuers/on_boarding/view/widgets/on_boarding_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  PageController onBoardingController = PageController();
  late OnBoardingCubit _onBoardingCubit;
  List<OnBoardingItemModel> _getMockOnBoardingItems() {
    return  [
      OnBoardingItemModel(
        banner: null,
        title: 'مزايدة من هاتفك',
        description:
        '“ قدّم عروضك في ثوانٍ , تابع المزاد من أي مكان.\n تحكُّم كامل بدون حضور فعلي “',
        image: ImageAssets.onBoarding1,
      ),
      OnBoardingItemModel(
        banner: null,
        title: 'عروض مزايدة شفافة',
        description:
        ' “راقب ارتفاع الأسعار في الوقت الحقيقي\n اطّلع على تفاصيل كل سيارة قبل المزايدة\n اتخذ قرارك بثقة ووضوح  “',
        image: ImageAssets.onBoarding2,
      ),
      OnBoardingItemModel(
        banner: null,
        title: 'شارك في المزادات في أي وقت ومن أي مكان',
        description:
        '“ تابع أحدث المزادات مباشرة وشاهد السيارات المعروضة بوضوح،\n وشارك في المنافسة لحظة بلحظة بسهولة وسرعة “',
        image: ImageAssets.onBoarding3,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    instance<AppPreferences>().setOnBoardingScreenViewed();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => instance<OnBoardingCubit>(),
      // create: (context) => instance<OnBoardingCubit>()..getOnBoarding(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: BlocBuilder<OnBoardingCubit, BaseState<OnBoardingModel>>(
          builder: (context, state) {
            _onBoardingCubit = instance<OnBoardingCubit>();
            if (state.status == Status.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                if (state.status == Status.failure)
                  Expanded(child: Center(child: Text(state.errorMessage ?? '')))
                else ...[
                  _onBoardingData(_getMockOnBoardingItems()),
                  SizedBox(height: 8.h),
                  _indicator(_getMockOnBoardingItems().length),
                ],
                SizedBox(height: 8.h),
                _startButton(),
                SizedBox(height: 3.h),
                _skipButton(),
                SizedBox(height: 12.h),
              ],
            );
          },
        ),
      ),
    );
  }

  _onBoardingData(List<OnBoardingItemModel> items) {
    return Expanded(
      flex: 2,
      child: PageView.builder(
        physics: const BouncingScrollPhysics(),
        controller: onBoardingController,
        onPageChanged: (int index) {
          _onBoardingCubit.goNext(index, items.length);
        },
        itemBuilder: (context, index) => OnBoardingWidget(item: items[index]),
        itemCount: items.length,
      ),
    );
  }

  _indicator(int length) {
    return SmoothPageIndicator(
      controller: onBoardingController,
      effect: WormEffect(
        dotColor: ColorManager.lightColor,
        dotHeight: 6.w,
        dotWidth: 6.w,
        spacing: 3.0.w,
        activeDotColor: ColorManager.primary,
      ),
      count: length,
    );
  }

  _startButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: _onBoardingCubit.isLast
          ? DefaultButtonWidget(
              onPressed: () {
                context.go(AppRouters.btmNav);
              },
              text: "\t\t${AppStrings.next.tr()}",
              color: ColorManager.primary,
              textColor: ColorManager.white,
              radius: 8.r,
              verticalPadding: 10.h,
            )
          : DefaultButtonWidget(
              onPressed: () {
                if (!_onBoardingCubit.isLast) {
                  onBoardingController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                } else {
                  onBoardingController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
              text: AppStrings.next.tr(),
              color: ColorManager.primary,
              textColor: ColorManager.white,
              verticalPadding: 10.h,
              radius: 8.r,
            ),
    );
  }

  _skipButton() {
    return DefaultButtonWidget(
      onPressed: () {
        context.go(AppRouters.btmNav);
      },
      text: "\t\t${AppStrings.skip.tr()}",
      elevation: 0,
      radius: 8.r,
      textStyle: getLightStyle(fontSize: 12.sp, color: ColorManager.black),
    );
  }
}
