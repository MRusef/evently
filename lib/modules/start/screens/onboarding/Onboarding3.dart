import 'package:evently_c21_online/modules/auth/screens/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/app_provider/app_provider.dart';
import '../../../../l10n/app_localizations.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    var theme = Theme.of(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/logo/logo.png",
                  width: 142.w,
                  color: theme.primaryColor,
                ),
              ),
              SizedBox(height: 24.h),
              Center(
                child: Image.asset(
                  "assets/OnbordingImages/illustraion.png",
                  width: 343.w,
                  color: theme.primaryColorLight,
                ),
              ),
              SizedBox(height: 24.h),
              Text('Connect with Friends & Share Moments', style: theme.textTheme.titleLarge),
              SizedBox(height: 8.h),
              Text('Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.', style: theme.textTheme.bodyMedium),
              SizedBox(height: 24.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return LoginScreen();
                    },));
                  },
                  child: Center(
                    child: Text(
                      "Get started",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],),
        ),
      ),
    );
  }
}
