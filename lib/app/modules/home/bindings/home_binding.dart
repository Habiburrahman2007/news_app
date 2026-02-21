import 'package:get/get.dart';
import 'package:news_app/app/data/service/news_service.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NewsService());
    Get.put(HomeController());
  }
}