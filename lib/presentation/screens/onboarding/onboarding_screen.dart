import 'package:flutter/material.dart';
import 'package:todomate/core/constants/app_colors.dart';
import 'package:todomate/core/constants/app_icons.dart';
import 'package:todomate/core/constants/app_images.dart';
import 'package:todomate/presentation/screens/dashboard/dashboard_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: Column(
        children: [
          Image.asset(
            AppImages.onboardingImage,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Text(
            textAlign: TextAlign.center,
            " Task Management &\n To-Do List",
            style: TextStyle(fontSize: 24),
          ),
          SizedBox(height: 15),
          Text(
            textAlign: TextAlign.center,
            'This productive tool is designed to help\n you better manage your task\n project-wise conveniently!',
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => DashboardScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: AppColors.primary,
                ),
                child: Row(
                  children: [
                    // Left empty space
                    const Expanded(child: SizedBox()),

                    // Center text
                    const Text(
                      'Let’s Start',
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    // Right icon
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Image.asset(AppIcons.arrowLeft, width: 20),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
