import 'package:bloc/bloc.dart';
import 'package:bloc_training/post/model/post_model.dart';
import 'package:meta/meta.dart';

import '../service/api_service.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final ApiService apiService;
  PostCubit(this.apiService) : super(PostLoading());

  Future<void> getPosts() async {
    try {
      final posts = await apiService.getPosts();
      emit(PostLoaded(posts: posts));
    } catch (e) {
      emit(PostError(message: e.toString()));
    }
  }

  Future<void> createPost(PostModel post) async {
    try {
      await apiService.createPost(post);
      emit(PostAdded(post: post));
      getPosts();
    } catch (e) {
      emit(PostError(message: e.toString()));
    }
  }

  Future<void> updatePost(PostModel post) async {
    try {
      await apiService.updatePost(post);
      emit(PostUpdated(post: post));
    } catch (e) {
      emit(PostError(message: e.toString()));
    }
  }

  Future<void> deletePost(int postId) async {
    try {
      await apiService.deletePost(postId);
      emit(PostDeleted(id: postId));
    } catch (e) {
      emit(PostError(message: e.toString()));
    }
  }
}
