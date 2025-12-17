import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../models/post.dart';
import '../services/api_service.dart';

class PostController extends GetxController {
  var posts = <Post>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  final api = ApiService();

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }

  void fetchData() async {
    try {
      isLoading(true);
      posts.value = await api.fetchPosts();
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading(false);
    }
  }
}
