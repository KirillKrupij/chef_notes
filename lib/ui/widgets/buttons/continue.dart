import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../data/styles.dart';
import 'click_area.dart';

enum CNHODContinueButtonColorType { accent, light, white }

class CNHODContinueButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color? color;
  final Color? colorText;
  final String name;
  final CNHODContinueButtonColorType type;
  final double? opacity;
  final double? radius;
  final double? fontSize;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final Widget? icon;

  const CNHODContinueButton({
    super.key,
    required this.onTap,
    required this.name,
    this.height,
    this.width,
    this.colorText,
    this.opacity,
    this.type = CNHODContinueButtonColorType.accent,
    this.radius,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return CHNOClickArea(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(radius ?? 20)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaY: 24, sigmaX: 24),
          child: Container(
            height: height ?? 56,
            width: width ?? double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(radius ?? 20)),
              color:
                  color ??
                  (type == CNHODContinueButtonColorType.white
                      ? chnokWhiteText
                      : type == CNHODContinueButtonColorType.light
                      ? const Color.fromRGBO(255, 255, 255, 0.2)
                      : chnokAccentColor),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: chnokLargeDefaultPadding,
            ),
            child: Opacity(
              opacity: opacity ?? 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Padding(
                      padding: const EdgeInsets.only(
                        right: chnokDefaultPadding / 2,
                      ),
                      child: icon,
                    ),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: fontSize ?? 17,
                      fontWeight: fontWeight ?? (FontWeight.w600),
                      letterSpacing: 0,
                      color:
                          colorText ??
                          (type == CNHODContinueButtonColorType.white
                              ? chnokAccentColor
                              : chnokWhiteText),
                      fontFamily: chnokFontFamily,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
