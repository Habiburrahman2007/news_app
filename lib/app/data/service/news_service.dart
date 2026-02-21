import 'package:get/get.dart';
import '../constants.dart';

class NewsService extends GetConnect {
  @override
  void onInit() {
    httpClient.timeout = const Duration(seconds: 10); // 🔥 WAJIB
    super.onInit();
  }

  Future<Response> fetchNews(String query) {
    String baseUrl = '${Endpoints.baseUrl}everything';
    Map<String, String> params = {
      'q': query,
      'sortBy': 'publishedAt',
      'language': 'en',
      'pageSize': '20',
      'apiKey': Endpoints.apiKey,
    };

    if (GetPlatform.isWeb) {
      String queryString = Uri(queryParameters: params).query;
      String targetUrl = '$baseUrl?$queryString';

      return get('https://api.allorigins.win/get', query: {'url': targetUrl});
    } else {
      return get(baseUrl, query: params);
    }
  }

  Future<Response> getNewsByCategory(String category) => get(
    "${Endpoints.baseUrl}/top-headlines",
    query: {
      "category": category,
      "country": "us",
      "apiKey": Endpoints.apiKey,
    }
  );
}
