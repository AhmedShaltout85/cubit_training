import '../model/post_model.dart';

abstract class PostRepo {
  //CRUD
  //Create
  Future<void> createPost(PostModel postData);
  //Read
  Future<List<PostModel>> getPosts();
  //Read by ID
  Future<PostModel?> getPostById(int postId);
  //Update
  Future<void> updatePost(PostModel postData);
  //Delete
  Future<void> deletePost(int postId);
}
