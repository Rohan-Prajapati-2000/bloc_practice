import 'package:bloc_practice/data/model/post_model.dart';
import 'package:dio/dio.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts();
  Future<PostModel> createPosts(PostModel post);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource{
  final Dio dio;

  PostRemoteDataSourceImpl({required this.dio});

  @override
  Future<PostModel> createPosts(PostModel post) async{
    final response = await dio.post(
      'https://jsonplaceholder.typicode.com/posts',
      data: post.toJson(),
    );
    return PostModel.fromJson(response.data);
  }

  @override
  Future<List<PostModel>> getPosts() async{
    try{
      final response = await dio.get("https://jsonplaceholder.typicode.com/posts");

      final List<dynamic> data = response.data;

      return data.map((e) => PostModel.fromJson(e)).toList();

    }catch (e){
      throw Exception(e);
    }
  }

}