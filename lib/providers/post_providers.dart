import 'package:flutter/material.dart';
import 'package:taghyeer_test/core/services/api_services.dart';

class PostProvider extends ChangeNotifier {
  final ApiService api = ApiService();

  List posts = [];

  bool isLoading = false;
  bool isPaginationLoading = false;

  int skip = 0;
  bool hasMore = true;

  Future<void> fetchPosts({bool loadMore = false}) async {
    if (loadMore) {
      isPaginationLoading = true;
    } else {
      isLoading = true;
    }

    notifyListeners();

    final response = await api.getPosts(skip);

    List newPosts = response.data['posts'];

    if (newPosts.isEmpty) {
      hasMore = false;
    } else {
      skip += 10;
      posts.addAll(newPosts);
    }

    isLoading = false;
    isPaginationLoading = false;

    notifyListeners();
  }
}
