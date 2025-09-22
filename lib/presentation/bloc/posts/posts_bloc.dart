import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/post.dart';
import '../../../domain/usecases/get_posts_usecase.dart';
import '../../../domain/usecases/get_post_usecase.dart';
import '../../../domain/usecases/create_post_usecase.dart';
import '../../../domain/usecases/update_post_usecase.dart';
import '../../../domain/usecases/delete_post_usecase.dart';
import 'posts_event.dart';
import 'posts_state.dart';

@injectable
class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetPostsUseCase _getPostsUseCase;
  final GetPostUseCase _getPostUseCase;
  final CreatePostUseCase _createPostUseCase;
  final UpdatePostUseCase _updatePostUseCase;
  final DeletePostUseCase _deletePostUseCase;

  PostsBloc(
      this._getPostsUseCase,
      this._getPostUseCase,
      this._createPostUseCase,
      this._updatePostUseCase,
      this._deletePostUseCase,
      ) : super(const PostsState.initial()) {
    on<LoadPosts>(_onLoadPosts);
    on<LoadPost>(_onLoadPost);
    on<CreatePost>(_onCreatePost);
    on<UpdatePost>(_onUpdatePost);
    on<DeletePost>(_onDeletePost);
    on<RefreshPosts>(_onRefreshPosts);
  }

  Future<void> _onLoadPosts(LoadPosts event, Emitter<PostsState> emit) async {
    print('BLOC: LoadPosts event received');
    emit(const PostsState.loading());

    final result = await _getPostsUseCase(GetPostsParams(
      page: event.page,
      limit: event.limit,
    ));

    result.fold(
          (failure) {
        print('BLOC: LoadPosts failed: ${failure.message}');
        emit(PostsState.error(failure.message));
      },
          (posts) {
        print('BLOC: LoadPosts succeeded with ${posts.length} posts');
        emit(PostsState.loaded(posts));
      },
    );
  }

  Future<void> _onLoadPost(LoadPost event, Emitter<PostsState> emit) async {
    print('BLOC: LoadPost event received for ID: ${event.id}');
    emit(const PostsState.loading());

    final result = await _getPostUseCase(GetPostParams(id: event.id));

    result.fold(
          (failure) {
        print('BLOC: LoadPost failed: ${failure.message}');
        emit(PostsState.error(failure.message));
      },
          (post) {
        print('BLOC: LoadPost succeeded for post: ${post.title}');
        emit(PostsState.loaded([post]));
      },
    );
  }

  Future<void> _onCreatePost(CreatePost event, Emitter<PostsState> emit) async {
    print('BLOC: CreatePost event received');
    print('BLOC: Title: ${event.title}');
    print('BLOC: Body: ${event.body.substring(0, event.body.length.clamp(0, 50))}...');

    // Don't emit loading state for create, keep current state
    final currentState = state;

    final result = await _createPostUseCase(CreatePostParams(
      title: event.title,
      body: event.body,
      userId: event.userId,
    ));

    result.fold(
          (failure) {
        print('BLOC: CreatePost failed: ${failure.message}');
        emit(PostsState.error(failure.message));
        // Restore previous state after showing error
        Future.delayed(const Duration(seconds: 2), () {
          if (!isClosed) {
            if (currentState is PostsLoaded) {
              emit(currentState);
            } else {
              emit(const PostsState.initial());
            }
          }
        });
      },
          (post) {
        print('BLOC: CreatePost succeeded, created post: ${post.title}');
        emit(PostsState.postCreated(post));

        if (currentState is PostsLoaded) {
          final List<Post> updatedPosts = [post, ...currentState.posts];
          emit(PostsState.loaded(updatedPosts));
        }
      },
    );
  }

  Future<void> _onUpdatePost(UpdatePost event, Emitter<PostsState> emit) async {
    print('🎪 BLOC: UpdatePost event received for ID: ${event.id}');

    final result = await _updatePostUseCase(UpdatePostParams(
      id: event.id,
      title: event.title,
      body: event.body,
    ));

    result.fold(
          (failure) {
        print('BLOC: UpdatePost failed: ${failure.message}');
        emit(PostsState.error(failure.message));
      },
          (post) {
        print('BLOC: UpdatePost succeeded for post: ${post.title}');
        emit(PostsState.postUpdated(post));

        // Update the post in the current list if we have posts loaded
        if (state is PostsLoaded) {
          final List<Post> currentPosts = (state as PostsLoaded).posts;
          final List<Post> updatedPosts = currentPosts.map((p) => p.id == post.id ? post : p).toList();
          emit(PostsState.loaded(updatedPosts));
        }
      },
    );
  }

  Future<void> _onDeletePost(DeletePost event, Emitter<PostsState> emit) async {
    print('BLOC: DeletePost event received for ID: ${event.id}');

    // Keep the current state and posts list
    final currentState = state;
    List<Post> currentPosts = [];

    if (currentState is PostsLoaded) {
      currentPosts = List.from(currentState.posts);
    }

    final result = await _deletePostUseCase(DeletePostParams(id: event.id));

    result.fold(
          (failure) {
        print('BLOC: DeletePost failed: ${failure.message}');
        emit(PostsState.error(failure.message));
      },
          (_) {
        print('BLOC: DeletePost succeeded for ID: ${event.id}');

        // Remove the deleted post from the current list
        final List<Post> updatedPosts = currentPosts.where((p) => p.id != event.id).toList();

        emit(PostsState.loaded(updatedPosts));
      },
    );
  }


  Future<void> _onRefreshPosts(RefreshPosts event, Emitter<PostsState> emit) async {
    print('🎪 BLOC: RefreshPosts event received');
    // Refresh without showing loading state
    final result = await _getPostsUseCase(GetPostsParams());

    result.fold(
          (failure) {
        print('BLOC: RefreshPosts failed: ${failure.message}');
        emit(PostsState.error(failure.message));
      },
          (posts) {
        print('BLOC: RefreshPosts succeeded with ${posts.length} posts');
        emit(PostsState.loaded(posts));
      },
    );
  }
}