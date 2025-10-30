part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostLoading extends PostState {}
final class PostLoaded extends PostState {
  final List<PostModel> posts;
  PostLoaded({required this.posts});
}

final class PostError extends PostState {
  final String message;
  PostError({required this.message});
}

final class PostDeleted extends PostState {
  final int id;
  PostDeleted({required this.id});
}
final class PostAdded extends PostState {
  final PostModel post;
  PostAdded({required this.post});
}
final class PostUpdated extends PostState {
  final PostModel post;
  PostUpdated({required this.post});
}