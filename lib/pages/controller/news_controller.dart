import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/state_manager.dart';

class NewsController extends GetxController{
  var title = 'News App with GetX'.obs;

  void updateBerita(){
    title.value = 'Berita Hari Ini';
  }
}