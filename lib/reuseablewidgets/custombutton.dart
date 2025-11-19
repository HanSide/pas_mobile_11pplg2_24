import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final IconData? icon;
  final Color? color;
  final double widthFactor;
  final bool isOutlined;
  final bool hasGradient;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.color,
    this.widthFactor = 0.8,
    this.isOutlined = false,
    this.hasGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          gradient: hasGradient && !isOutlined
              ? AppColors.primaryGradient
              : null,
          borderRadius: BorderRadius.circular(16),
          boxShadow: !isOutlined && !isLoading ? AppColors.buttonShadow : null,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isOutlined
                ? Colors.transparent
                : (hasGradient ? Colors.transparent : (color ?? AppColors.primary)),
            foregroundColor: isOutlined ? (color ?? AppColors.primary) : AppColors.textWhite,
            elevation: 0,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: isOutlined
                  ? BorderSide(color: color ?? AppColors.primary, width: 2)
                  : BorderSide.none,
            ),
          ),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.textWhite,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) Icon(icon, size: 20),
                    if (icon != null) const SizedBox(width: 10),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isOutlined ? (color ?? AppColors.primary) : AppColors.textWhite,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}