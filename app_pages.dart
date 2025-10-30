import 'package:get/get.dart';

import '../modules/farm_field_overview/bindings/farm_field_overview_binding.dart';
import '../modules/farm_field_overview/views/farm_field_overview_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/scanning_page/bindings/scanning_page_binding.dart';
import '../modules/scanning_page/views/scanning_page_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.FARM_FIELD_OVERVIEW;

  static final routes = [
    GetPage(name: _Paths.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: _Paths.SCANNING_PAGE,
      page: () => ScanningPageView(),
      binding: ScanningPageBinding(),
    ),
    GetPage(
      name: _Paths.FARM_FIELD_OVERVIEW,
      page: () => const FarmFieldOverviewView(),
      binding: FarmFieldOverviewBinding(),
    ),
  ];
}
