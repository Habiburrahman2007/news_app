import 'package:get/get.dart';
import 'dart:convert';
import 'package:news_app/app/data/model/news_model.dart';
import 'package:news_app/app/data/service/news_service.dart';

class HomeController extends GetxController {
  final NewsService newsService = Get.find();

  var articles = <Article>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  final List<String> categories = [
    "Indonesia",
    "Bussiness",
    "Technology",
    "Entertaiment",
    "Health",
    "Science",
    "Sports",
  ];

  var selectedCategory = "Indonesia".obs;

  @override
  void onInit() {
    super.onInit();
    getNews();
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    getNews(); // Fetch news when category changes
  }

  void getNews() async {
    try {
      isLoading(true);
      errorMessage('');

      final response = await newsService
          .fetchNews(selectedCategory.value)
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        dynamic jsonData = response.body;

        if (GetPlatform.isWeb &&
            jsonData is Map &&
            jsonData.containsKey('contents')) {
          try {
            if (jsonData['contents'] is String) {
              jsonData = jsonDecode(jsonData['contents']);
            }
          } catch (e) {
            errorMessage('Gagal parsing proxy data: $e');
            return;
          }
        }

        if (jsonData is String) {
          jsonData = jsonDecode(jsonData);
        }

        final newsData = NewsResponse.fromJson(jsonData);
        articles.assignAll(newsData.articles);

        if (newsData.articles.isEmpty) {
          errorMessage('Tidak ada data ditemukan.');
        }
      } else {
        errorMessage(
          'Error: ${response.statusCode} ${response.statusText ?? "Unknown Error"}',
        );
        if (response.body != null && response.body is Map) {
          final body = response.body as Map;
          if (body['message'] != null) {
            errorMessage('API Error: ${body['message']}');
          }
        }
      }
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        errorMessage(
          'Koneksi timeout (30 detik). Jaringan lambat atau Proxy sibuk. Silakan coba lagi.',
        );
      } else {
        errorMessage('Exception: $e');
      }
    } finally {
      isLoading(false);
    }
  }
}
