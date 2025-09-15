import 'package:bloc_practice/domain/entities/post_entity.dart';

abstract class PostRepository{
  Future<List<PostEntity>> getPosts();
  Future<PostEntity> createPost(PostEntity post);
}

