import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/app_provider/app_provider.dart';
import '../../../../l10n/app_localizations.dart';
import 'Onboarding1.dart';
import 'Onboarding3.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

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
                  "assets/OnbordingImages/being-creative (1).png",
                  width: 343.w,
                  color: theme.primaryColorLight,
                ),
              ),
              SizedBox(height: 24.h),
              Text('Effortless Event Planning', style: theme.textTheme.titleLarge),
              SizedBox(height: 8.h),
              Text('Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.', style: theme.textTheme.bodyMedium),
              SizedBox(height: 24.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return OnboardingScreen3();
                    },));
                  },
                  child: Center(
                    child: Text(
                      "Next",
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
