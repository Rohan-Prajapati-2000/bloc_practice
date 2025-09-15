import 'package:bloc_practice/data/datasources/post_remote_data_source.dart';
import 'package:bloc_practice/data/repositories/post_repository_impl.dart';
import 'package:bloc_practice/domain/entities/post_entity.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'data/model/post_model.dart';

void main() async{
  
  WidgetsFlutterBinding.ensureInitialized();
  final dio = Dio(
    BaseOptions(
      validateStatus: (status) => true,
    ),
  );
  // final response = await dio.get("https://jsonplaceholder.typicode.com/posts");
  // final List data = response.data;
  // print(response.statusCode);
  // final posts = data.map((e) => PostModel.fromJson(e)).toList();
  // print("==============================>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${posts[0]}");
  // print(response.data[0]);


  final remoteDataSource = PostRemoteDataSourceImpl(dio: dio);
  final repository = PostRepositoryImpl(remoteDataSource: remoteDataSource);
  final List<PostEntity> posts = await repository.getPosts();

  print(posts);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        body: Center(
          child: Text("JSONPlaceholder + BLoC Setup Done"),
        ),
      )
    );
  }
}

