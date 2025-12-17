import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample_project/controllers/post_controller.dart';

class PostListPage extends StatelessWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final PostController controller = Get.put(PostController());

    return Scaffold(
        appBar: AppBar(title: const Text("Posts")),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.error.isNotEmpty) {
            return Center(child: Text(controller.error.value));
          }

          return ListView.builder(
            itemCount: controller.posts.length,
            itemBuilder: (_, index) {
              return ListTile(
                title: Text(
                  controller.posts[index].title,
                  style: const TextStyle(fontSize: 18, color: Colors.green),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(controller.posts[index].body),
                ),
              );
            },
          );
        }));
  }
}
