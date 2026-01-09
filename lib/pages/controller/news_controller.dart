import 'dart:convert';

import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/state_manager.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/services/news_service.dart';

class NewsController extends GetxController {
  final NewsService serevice = NewsService();

  var title = 'News App with GetX'.obs;
  var isLoading = false.obs;

  Future fetchNews() async {
    try {
      isLoading.value = true;
      title.value = await serevice.getTopHeadLines();
    } catch (e) {
      title.value = 'Error fetching news $e';
    } finally {
      isLoading.value = false;
    }
  }
}
