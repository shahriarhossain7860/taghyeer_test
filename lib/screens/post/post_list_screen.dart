import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taghyeer_test/providers/post_providers.dart';

class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = Provider.of<PostProvider>(context, listen: false);

    provider.fetchPosts();

    controller.addListener(() {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        if (provider.hasMore && !provider.isPaginationLoading) {
          provider.fetchPosts(loadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (provider.posts.isEmpty) {
      return const Center(
        child: Text("No Data Available"),
      );
    }

    return ListView.builder(
      controller: controller,
      itemCount: provider.posts.length + (provider.isPaginationLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.posts.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final post = provider.posts[index];

        return ListTile(
          title: Text(post['title']),
          subtitle: Text(
            post['body'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    );
  }
}
