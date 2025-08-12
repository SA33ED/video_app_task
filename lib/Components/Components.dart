
import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../Constants/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';





class Button extends StatelessWidget {
  final double fontSize;
  final Function function;
  final String text;
  final Color textColor;
  final Color? borderColor;
  final Color color;
  final Color color1;
  final Color color2;
  final Color iconColor;
  final double height;
  final Widget? icon;
  final bool isGradient;
  final bool isRounded;
  final bool useCustomColors; // New parameter

  const Button({
    super.key,
    this.fontSize = 16,
    required this.function,
    required this.text,
    this.textColor = Colors.white,
    this.iconColor = Colors.white,
    this.color = AppColors.mainColor1,
    this.color1 = AppColors.mainColor1,
    this.color2 = AppColors.mainColor2,
    this.height = 50,
    this.borderColor,
    this.icon,
    this.isGradient = false,
    this.isRounded = false,
    this.useCustomColors = false, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final effectiveTextColor = textColor != Colors.white && textColor != Colors.black
        ? textColor
        : isDarkMode ? Colors.white : Colors.white;
    final effectiveIconColor = iconColor != Colors.white && iconColor != Colors.black
        ? iconColor
        : isDarkMode ? Colors.white : Colors.white;
    final effectiveBorderColor = borderColor ?? (isDarkMode ? AppColors.darkMainColor1 : AppColors.mainColor1);
    final effectiveColor1 = useCustomColors ? color1 : (isDarkMode ? AppColors.darkMainColor1 : color1);
    final effectiveColor2 = useCustomColors ? color2 : (isDarkMode ? AppColors.darkMainColor3 : color2);

    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: isGradient ? [effectiveColor1, effectiveColor2] : [effectiveColor1, effectiveColor1],
        ),
        color: !isGradient ? effectiveColor1 : null,
        borderRadius: isRounded
            ? BorderRadius.only(topRight: Radius.circular(16.r), topLeft: Radius.circular(16.r))
            : BorderRadius.circular(20.r),
        border: Border.all(
          color: effectiveBorderColor,
          width: 1.0,
        ),
      ),
      width: double.infinity,
      child: MaterialButton(
        onPressed: () {
          function();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: icon == null ? 0 : 8),
            icon != null
                ? IconTheme(
              data: IconThemeData(color: effectiveIconColor),
              child: icon!,
            )
                : const SizedBox.shrink(),
            Text(
              text,
              style: TextStyle(
                color: effectiveTextColor,
                fontSize: fontSize.sp,
                fontWeight: FontWeight.w400,
              )

            ),
          ],
        ),
      ),
    );
  }
}


class CustomSnackbar {
  static void show(BuildContext context, String message, {IconData? icon, bool isError = false}) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;  // Declare overlayEntry as late to initialize it after it's built

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 20,
        left: 10,
        right: 10,
        child: Material(
          color: Colors.transparent,
          child: Dismissible(
            key: const ValueKey("dismiss_snackbar"),
            direction: DismissDirection.horizontal ,
            onDismissed: (direction) {
              overlayEntry.remove();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(10),
                gradient:  LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [isError? Colors.red :  AppColors.mainColor1, isError?  const Color(0xFFD50000) :  AppColors.mainColor3],
                ),
                boxShadow: const [

                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6.0,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (icon != null) Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(10),
                gradient:  LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [isError? Colors.red :  AppColors.mainColor1, isError?  const Color(0xFFD50000) :  AppColors.mainColor1],
                ),
                boxShadow: const [

                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6.0,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 26)),
                  if (icon != null) const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style:  TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 3), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }
}





class Loading extends StatelessWidget {
  final double height;

  const Loading({
    super.key,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AlertDialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        content: SizedBox(
          height: height.h,
          width: double.infinity,
          child: Center(
            child: Lottie.asset('lib/assets/images/gif/GuitaraLoading.json'),
          ),
        ),
      ),
    );
  }
}

