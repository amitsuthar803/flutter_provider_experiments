import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:monthly/providers/comment_provider.dart';

class PostCommentsPage extends StatefulWidget {
  final int postId;

  const PostCommentsPage({super.key, required this.postId});

  @override
  State<PostCommentsPage> createState() => _PostCommentsPageState();
}

class _PostCommentsPageState extends State<PostCommentsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommentProvider>().fetchCommentsByPost(widget.postId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final commentProvider = context.watch<CommentProvider>();

    if (commentProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text("Comments for Post ${widget.postId}")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (commentProvider.error != null) {
      return Scaffold(body: Center(child: Text(commentProvider.error!)));
    }

    return Scaffold(
      appBar: AppBar(title: Text("Comments for Post ${widget.postId}")),
      body: ListView.builder(
        itemCount: commentProvider.comments.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(commentProvider.comments[i].name),
          subtitle: Text(commentProvider.comments[i].body),
        ),
      ),
    );
  }
}
