import 'package:news_app/app/data/model/news_model.dart';
import 'package:get/get.dart';

class DetailNewsController extends GetxController {
  late final Article article;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Article) {
      article = Get.arguments as Article;
    } else {
      article = Article(
        title: "Data Error",
        author: "-",
        description: "Data lost. Please go back.",
        urlToImage: "",
        url: "",
        publishedAt: "-",
        content: "",
      );
    }
  }
}
