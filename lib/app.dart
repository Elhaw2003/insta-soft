import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insta_soft_app/core/routing/router_generation_config.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'انستا سوفت',
          debugShowCheckedModeBanner: false,
          routerConfig: RouterGenerationConfig.router,
        );
      },
    );
  }
}
