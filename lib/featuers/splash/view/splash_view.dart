import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:base_project/app/app_constants.dart';
import 'package:base_project/app/app_prefs.dart';
import 'package:base_project/app/di.dart';
import 'package:base_project/common/resources/app_router.dart';
import 'package:base_project/common/resources/assets_manager.dart';
import 'package:base_project/common/resources/color_manager.dart';
import 'package:base_project/common/resources/values_manager.dart';
import 'package:base_project/local_notification_and_token.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final AppPreferences _appPreferences = instance<AppPreferences>();
  late Timer _timer;

  _startDelay() {
    _timer = Timer(AppConstants.splashDuration, _goNext);
  }

  Future<void> setupInteractedMessage() async {
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  void _handleMessage(RemoteMessage message) async {
    debugPrint('message ==================> ${message.data.toString()}');
  }

  _goNext() async {
    globalMethods.registerNotification(context);
    setupInteractedMessage();
    if(instance<AppPreferences>().isOnBoardingScreenViewed()){
        context.go(AppRouters.btmNav,
        extra: {'refreshKey': UniqueKey()},
        );
    }else{
      context.go(AppRouters.onBoarding);
    }
  }

  @override
  void initState() {
    super.initState();
    language = _appPreferences.getAppLanguage();
    userRole = _appPreferences.getRole();
    _startDelay();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(AssetImage(GifsAssets.splashLogoGif), context);
    precacheImage(AssetImage(ImageAssets.logo), context);
    _appPreferences.getLocale().then((locale) {
      if(mounted) context.setLocale(locale);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Center(
        child: Image.asset(GifsAssets.splashLogoGif,fit: BoxFit.none,),
      ),
    );
  }

  @override
  dispose() {
    _timer.cancel();
    super.dispose();
  }
}
