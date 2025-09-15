import 'package:bloc_practice/data/datasources/post_remote_data_source.dart';
import 'package:bloc_practice/data/model/post_model.dart';
import 'package:bloc_practice/domain/entities/post_entity.dart';
import 'package:bloc_practice/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PostEntity> createPost(PostEntity post) async {
    try {
      final model = PostModel(
          id: post.id,
          userId: post.userId,
          title: post.title,
          body: post.body
      );

      final createModel = await remoteDataSource.createPosts(model);
      return createModel;

    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      final models = await remoteDataSource.getPosts();
      print("======================>>>>>>>>>>>>>>>>>>>>>>>${models}");
      return models;
    } catch (e) {
      throw Exception(e);
    }
  }

}