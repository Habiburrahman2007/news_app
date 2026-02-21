import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:news_app/app/data/model/news_model.dart';
import 'package:news_app/app/data/service/news_service.dart';

class CariController extends GetxController {
  late final NewsService newsService; // Late init
  final searchController = TextEditingController();
  final RxString query = ''.obs;

  var articles = <Article>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    newsService = Get.find<NewsService>(); // Find here safely

    debounce(query, (val) {
      print("Debounce triggered: $val");
      if (query.isNotEmpty) {
        searchNews(query.value);
      } else {
        articles.clear();
      }
    }, time: const Duration(milliseconds: 800));
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void onSearch(String value) {
    query.value = value;
  }

  void searchNews(String q) async {
    try {
      isLoading(true);
      errorMessage('');
      articles.clear();

      final response = await newsService
          .fetchNews(q)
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
          errorMessage('Tidak ada berita ditemukan untuk "$q"');
        }
      } else {
        errorMessage('Error: ${response.statusCode} - ${response.statusText}');
      }
    } catch (e) {
      errorMessage('Terjadi kesalahan: $e');
    } finally {
      isLoading(false);
    }
  }
}
