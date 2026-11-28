import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle textStylePoppins = GoogleFonts.poppins();

  static TextStyle textStylePoppinsLight = GoogleFonts.poppins(
    fontWeight: FontWeight.w300,
  );

  static TextStyle textStylePoppinsRegular = GoogleFonts.poppins(
    fontWeight: FontWeight.w400,
  );

  static TextStyle textStylePoppinsMedium = GoogleFonts.poppins(
    fontWeight: FontWeight.w500,
  );

  static TextStyle textStylePoppinsSemiBold = GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
  );

  static TextStyle textStylePoppinsBold = GoogleFonts.poppins(
    fontWeight: FontWeight.w700,
  );

  static TextStyle textStylePoppinsSemiExtraBold = GoogleFonts.poppins(
    fontWeight: FontWeight.w800,
  );

  static TextStyle textStylePoppinsExtraBold = GoogleFonts.poppins(
    fontWeight: FontWeight.w900,
  );
}
