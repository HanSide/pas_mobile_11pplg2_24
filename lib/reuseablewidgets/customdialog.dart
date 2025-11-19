import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/custombutton.dart';

class CustomDialogs {
  static void showSuccess({
    required String title,
    required String message,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.success.withOpacity(0.8),
                      AppColors.success,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.success.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  size: 50,
                  color: AppColors.textWhite,
                ),
              ),
              
              const SizedBox(height: 24),
              
              CustomText(
                text: title,
                size: 24,
                weight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              
              const SizedBox(height: 12),
              
              CustomText(
                text: message,
                size: 15,
                color: AppColors.textSecondary,
                align: TextAlign.center,
              ),
              
              const SizedBox(height: 28),
              
              CustomButton(
                text: "OK",
                color: AppColors.success,
                onPressed: () {
                  Get.back();
                  onConfirm?.call();
                },
                widthFactor: 1,
                hasGradient: false,
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  // Error Dialog
  static void showError({
    required String title,
    required String message,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.error.withOpacity(0.8),
                      AppColors.error,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.error.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.error_rounded,
                  size: 50,
                  color: AppColors.textWhite,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Title
              CustomText(
                text: title,
                size: 24,
                weight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              
              const SizedBox(height: 12),
              
            
              CustomText(
                text: message,
                size: 15,
                color: AppColors.textSecondary,
                align: TextAlign.center,
              ),
              
              const SizedBox(height: 28),
              
              CustomButton(
                text: "Try Again",
                color: AppColors.error,
                onPressed: () {
                  Get.back();
                  onConfirm?.call();
                },
                widthFactor: 1,
                hasGradient: false,
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }


  static void showWarning({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.warning.withOpacity(0.8),
                      AppColors.warning,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.warning.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.warning_rounded,
                  size: 50,
                  color: AppColors.textWhite,
                ),
              ),
              
              const SizedBox(height: 24),
              
              CustomText(
                text: title,
                size: 24,
                weight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              
              const SizedBox(height: 12),

              CustomText(
                text: message,
                size: 15,
                color: AppColors.textSecondary,
                align: TextAlign.center,
              ),
              
              const SizedBox(height: 28),
              
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: "Cancel",
                      color: AppColors.textSecondary,
                      isOutlined: true,
                      onPressed: () {
                        Get.back();
                        onCancel?.call();
                      },
                      widthFactor: 1,
                    ),
                  ),
                  
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      text: "Confirm",
                      color: AppColors.warning,
                      onPressed: () {
                        Get.back();
                        onConfirm();
                      },
                      widthFactor: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}