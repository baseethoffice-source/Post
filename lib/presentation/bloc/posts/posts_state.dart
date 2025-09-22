import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/post.dart';

part 'posts_state.freezed.dart';

@freezed
class PostsState with _$PostsState {
  const factory PostsState.initial() = PostsInitial;
  const factory PostsState.loading() = PostsLoading;
  const factory PostsState.loaded(List<Post> posts) = PostsLoaded;
  const factory PostsState.postCreated(Post post) = PostCreated;
  const factory PostsState.postUpdated(Post post) = PostUpdated;
  const factory PostsState.postDeleted(int postId) = PostDeleted;
  const factory PostsState.error(String message) = PostsError;
}