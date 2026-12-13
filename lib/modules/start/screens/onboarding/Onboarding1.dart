import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/app_provider/app_provider.dart';
import '../../../../l10n/app_localizations.dart';
import 'Onboarding2.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context,) {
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
                "assets/OnbordingImages/hot-trending.png",
                width: 343.w,
                color: theme.primaryColorLight,
              ),
            ),
            SizedBox(height: 24.h),
            Text('Find Events That Inspire You', style: theme.textTheme.titleLarge),
            SizedBox(height: 8.h),
            Text('Dive into a world of events crafted to fit your unique interests. Whether you are into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you', style: theme.textTheme.bodyMedium),
              SizedBox(height: 24.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return OnboardingScreen2();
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
