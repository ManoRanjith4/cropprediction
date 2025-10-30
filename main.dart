import 'package:crop_master/app/utils/ui/theme/colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    GetMaterialApp(
      title: "Crop Master",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: GoogleFonts.quicksandTextTheme(),
        scaffoldBackgroundColor: primaryBG
      ),
    ),
  );
}

class MainController {
  static Size size = Size.zero;
  static EdgeInsets padding = EdgeInsets.zero;

  /// Call this in your root widget's build method
  static void init(BuildContext context) {
    size = MediaQuery.sizeOf(context);
    padding = MediaQuery.paddingOf(context);
  }
}
