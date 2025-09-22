import 'package:freezed_annotation/freezed_annotation.dart';

part 'posts_event.freezed.dart';

@freezed
class PostsEvent with _$PostsEvent {
  const factory PostsEvent.loadPosts({int? page, int? limit}) = LoadPosts;
  const factory PostsEvent.loadPost(int id) = LoadPost;
  const factory PostsEvent.createPost({
    required String title,
    required String body,
    int? userId,
  }) = CreatePost;
  const factory PostsEvent.updatePost({
    required int id,
    required String title,
    required String body,
  }) = UpdatePost;
  const factory PostsEvent.deletePost(int id) = DeletePost;
  const factory PostsEvent.refreshPosts() = RefreshPosts;
}
