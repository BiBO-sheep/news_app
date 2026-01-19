import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:news_app/pages/controller/news_controller.dart';
import 'package:news_app/pages/detail_page.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/widgets/loading_shimmer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    NewsController controller = Get.put(NewsController());

    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        centerTitle: true,
        actions: [IconButton(icon: Icon(Icons.search), onPressed: () {})],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Obx(() {
                if (controller.isLoading) {
                  return LoadingShimmer();
                }
                return RefreshIndicator(
                  semanticsLabel: 'pull to refresh',
                  onRefresh: controller.refreshNews,
                  child: ListView.builder(
                    itemCount: controller.articles.length,
                    itemBuilder: (context, index) {
                      final articles = controller.articles[index];

                      // return ListTile(
                      //   title: Text(articles.title!),
                      //   subtitle: Text(articles.description ?? 'No Description'),
                      //   onTap: () => Get.toNamed(
                      //     '/detail',
                      //     arguments: controller.articles[index],
                      //   ),
                      // );
                      
                      return Card(
                        padding: EdgeInsets.only(bottom: 16),
                        elevation: 2, // digunakan untuk memberikan efek bayangan
                        shadowColor: AppColors.cardShadow,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
                        child: Column(
                          children: [
                            // image
                            if (articles.urlToImage != null)
                            CachedNetworkImage(imageUrl: articles.urlToImage!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            placeholder: (context, url) {
                              return Container(
                                height: 200,
                                color: AppColors.divider,
                                child: Center(child: CircularProgressIndicator()),
                              );
                            },
                            errorWidget: (context, url, error) => Container(
                              height: 200,
                              child: Center(child: Icon(Icons.image_not_supported,
                              size: 36,
                              color: AppColors.textHint     ,
                              ),),),
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(articles.source!.name!),
                                ),
                              ],
                            )
                          ],
                        ),                       
                      );
                      
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
