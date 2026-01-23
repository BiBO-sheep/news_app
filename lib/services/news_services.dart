import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:news_app/models/news_response_model.dart';
import 'package:news_app/utils/constants.dart';

class NewsServices {
  var isLoading = false.obs;
  static const String _basedUrl = Constant.basedUrl;
  static final String _apiKey = Constant.apiKey;

  Future<NewsResponseModel> goToHeadines({
    String country = Constant.country,
    String? category,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {
        'apiKey': _apiKey,
        'country': country,
        'page': page.toString(),
        'pageSize': pageSize.toString(),
      };
      if (category != null && category.isNotEmpty) {
        queryParams['category'] = category;
      }

      final url = Uri.parse(
        '$_basedUrl${Constant.topHeadLines}',
      ).replace(queryParameters: queryParams);

      final response = await http.get(url);
      log(
        'API Response: $url, Status Code: ${response.statusCode}, Body: ${response.body}',
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] != 'ok') {
          throw Exception('Error from API: ${data['message']}');
        }
        return NewsResponseModel.fromJson(data);
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Error fetching headlines: $e');
    }
  }

  Future<NewsResponseModel> searchNews({
    required String query,
    int page = 1,
    int pageSize = 30,
    String? sortBy,
  }) async {
    try {
      final Map<String, String> queryParams = {
        'apiKey': _apiKey,
        'q': query,
        'page': page.toString(),
        'pageSize': pageSize.toString(),
      };

      if (sortBy != null && sortBy.isNotEmpty) {
        queryParams['sortBy'] = sortBy;
      }

      final url = Uri.parse(
        '$_basedUrl${Constant.everything}',
      ).replace(queryParameters: queryParams);

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return NewsResponseModel.fromJson(data);
      } else {
        throw Exception('Failed to search news');
      }
    } catch (e) {
      throw Exception('Error searching news: $e');
    }
  }
}
