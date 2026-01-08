import 'dart:convert';

import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/state_manager.dart';
import 'package:http/http.dart' as http;

class NewsController extends GetxController {
  var title = 'News App with GetX'.obs;
  var isLoading = false.obs;

  Future fetchNews() async {
    isLoading.value = true;

    final url = Uri.parse(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=a1b0451aa5394205a3550804a5cf1e7d',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      title.value = data['articles'][10]['title'];
    } else {
      title.value = 'Failed to load news';
    }

    isLoading.value = false;
  }
}
