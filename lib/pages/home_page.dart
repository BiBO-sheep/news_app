import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/pages/controller/news_controller.dart';
import 'package:news_app/pages/detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    NewsController controller = Get.put(NewsController());

    return Scaffold(
      appBar: AppBar(title: Text('Home Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Ini adalah HomePage"),
            Expanded(
              child: Obx(() {
                if (controller.isLoading) {
                  return CircularProgressIndicator();
                }
                return ListView.builder(
                  itemCount: controller.articles.length,
                  itemBuilder: (context, index) {
                    final articles = controller.articles[index];

                    return ListTile(
                      title: Text(articles.title!),
                      subtitle: Text(articles.description ?? 'No Description'),
                      onTap: () => Get.toNamed('/detail', arguments: controller.articles[index]),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
