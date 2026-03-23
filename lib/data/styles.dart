import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const double chnokDefaultPadding = 16;
const double chnokLargeDefaultPadding = 20;
const Color chnokWhiteText = Colors.white;

const double chnokBottomBarHeight = 70;

const BorderRadius chnokLargeBorderRadius = BorderRadius.all(
  Radius.circular(24),
);
const BorderRadius chnokSmallBorderRadius = BorderRadius.all(
  Radius.circular(12),
);

const BorderRadius chnokScreenBorder = BorderRadius.vertical(
  top: Radius.circular(38),
);

const String chnokFontFamily = 'SFProDisplay';

const Color chnokLightBackgroundColor = Color.fromRGBO(255, 255, 255, 1);
const Color chnokLightCardColor = Color.fromRGBO(248, 248, 248, 1);
const Color chnokAccentColor = Color.fromRGBO(255, 162, 56, 1);
const Color chnokGreyColor = Color.fromRGBO(191, 191, 191, 1);
const Color chnokPromptTextColor = Color.fromRGBO(0, 0, 0, 1);

const Brightness brightness = Brightness.light;

const Border cnhokBorder = Border(
  top: BorderSide(color: Color.fromRGBO(230, 230, 230, 1)),
);

const List<BoxShadow> chnokBoxShadow = [
  BoxShadow(
    color: Color.fromRGBO(72, 40, 0, 0.04),
    offset: Offset(0, 2),
    blurRadius: 48,
  ),
];

class CNHOAppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: chnokLightBackgroundColor,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leadingWidth: 76,
      systemOverlayStyle: SystemUiOverlayStyle(statusBarBrightness: brightness),
      backgroundColor: chnokLightBackgroundColor,
      titleTextStyle: TextStyle(
        color: chnokPromptTextColor,
        fontWeight: FontWeight.w500,
        fontSize: 17,
        height: 20 / 17,
        fontFamily: chnokFontFamily,
      ),
    ),
    dividerTheme: DividerThemeData(
      color: chnokPromptTextColor.withAlpha(51), // 0.2 opacity ≈ 51/255
    ),
    colorScheme: ColorScheme.fromSwatch(
      cardColor: chnokLightCardColor,
      backgroundColor: chnokLightBackgroundColor,
      brightness: brightness,
      errorColor: const Color.fromRGBO(242, 83, 84, 1),
      accentColor: chnokAccentColor,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 40,
        fontFamily: chnokFontFamily,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 24,
        fontFamily: chnokFontFamily,
        height: 1.2,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 20,
        fontFamily: chnokFontFamily,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 17,
        fontFamily: chnokFontFamily,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 16,
        fontFamily: chnokFontFamily,
        letterSpacing: 0,
        height: 20 / 16,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        color: chnokPromptTextColor,
        fontSize: 12,
        height: 1,
        letterSpacing: 0,
        fontFamily: chnokFontFamily,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
