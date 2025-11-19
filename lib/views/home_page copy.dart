import 'package:flutter/material.dart';
import 'package:monthly/providers/comment_provider.dart';
import 'package:monthly/providers/post_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().fetchPosts();
      context.read<CommentProvider>().fetchComments();
    });
  }

  @override
  Widget build(BuildContext context) {
    final postProvider = context.watch<PostProvider>();
    final commentProvider = context.watch<CommentProvider>();

    // 1. Handle error first
    if (postProvider.error != null || commentProvider.error != null) {
      return Scaffold(
        body: Center(child: Text(postProvider.error ?? commentProvider.error!)),
      );
    }

    // 2. Handle loading
    if (postProvider.isLoading || commentProvider.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // 3. Render UI safely
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Column(
        children: [
          const Text("Posts", style: TextStyle(fontSize: 18)),
          Expanded(
            child: ListView.builder(
              itemCount: postProvider.posts.length,
              itemBuilder: (_, i) =>
                  ListTile(title: Text(postProvider.posts[i].title)),
            ),
          ),
          const Divider(),
          const Text("Comments", style: TextStyle(fontSize: 18)),
          Expanded(
            child: ListView.builder(
              itemCount: commentProvider.comments.length,
              itemBuilder: (_, i) =>
                  ListTile(title: Text(commentProvider.comments[i].email)),
            ),
          ),
        ],
      ),
    );
  }
}
