import 'package:flutter/material.dart';
import 'package:monthly/providers/comment_provider.dart';
import 'package:monthly/providers/post_provider.dart';
import 'package:monthly/providers/user_provider.dart';
import 'package:monthly/repository/app_repository.dart';
import 'package:monthly/services/comment_service.dart';
import 'package:monthly/services/post_service.dart';
import 'package:monthly/services/user_service.dart';
import 'package:monthly/views/home_page.dart';
import 'package:provider/provider.dart';

void main() {
  final postService = PostService();
  final userService = UserService();
  final commentService = CommentService();

  final appRepository = AppRepository(
    postService: postService,
    userService: userService,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider(appRepository)),
        ChangeNotifierProvider(create: (_) => UserProvider(appRepository)),

        ChangeNotifierProvider(create: (_) => CommentProvider(commentService)),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}
