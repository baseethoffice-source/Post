import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../../core/error/failures.dart';
import '../models/post_model.dart';
import '../remote/api_client.dart';
import '../models/create_post_request.dart';

@LazySingleton(as: PostRepository)
class PostRepositoryImpl implements PostRepository {
  final ApiClient _apiClient;

  PostRepositoryImpl(this._apiClient);

  @override
  Future<Either<Failure, List<Post>>> getPosts({int? page, int? limit}) async {
    try {
      print('📡 REPO: Fetching posts from API...');
      final response = await _apiClient.getPosts(page: page, limit: limit);

      print('📡 REPO: API Response received');
      print('📡 REPO: Success: ${response.success}');
      print('📡 REPO: Data: ${response.data}');
      print('📡 REPO: Data type: ${response.data.runtimeType}');

      if (response.success && response.data != null) {
        // Convert dynamic list to PostModel list, then to entities
        final List<PostModel> postModels = (response.data as List)
            .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
            .toList();

        final posts = postModels.map((model) => model.toEntity()).toList();
        print('✅ REPO: Successfully converted ${posts.length} posts to entities');
        return Right(posts);
      } else {
        print('❌ REPO: API returned unsuccessful response');
        return Left(ServerFailure(response.message ?? 'Failed to fetch posts'));
      }
    } on DioException catch (e) {
      print('❌ REPO: DioException occurred: ${e.message}');
      return Left(_handleDioError(e));
    } catch (e) {
      print('❌ REPO: Unexpected error: $e');
      return Left(ServerFailure('Unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, Post>> getPost(int id) async {
    try {
      print('📡 REPO: Fetching post with ID: $id');
      final response = await _apiClient.getPost(id);

      if (response.success && response.data != null) {
        final postModel = PostModel.fromJson(response.data as Map<String, dynamic>);
        final post = postModel.toEntity();
        print('✅ REPO: Successfully fetched post: ${post.title}');
        return Right(post);
      } else {
        return Left(ServerFailure(response.message ?? 'Failed to fetch post'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, Post>> createPost({
    required String title,
    required String body,
    int? userId,
  }) async {
    try {
      print('📡 REPO: Creating new post...');
      print('📡 REPO: Title: $title');
      print('📡 REPO: Body: ${body.substring(0, body.length.clamp(0, 50))}...');
      print('📡 REPO: UserID: $userId');

      final request = CreatePostRequest(
        title: title,
        body: body,
        userId: userId ?? 1,
      );

      print('📡 REPO: Request data: ${request.toJson()}');

      final response = await _apiClient.createPost(request);
      print('📡 REPO: Create post response received');

      if (response.success && response.data != null) {
        final postModel = PostModel.fromJson(response.data as Map<String, dynamic>);
        final post = postModel.toEntity();
        print('✅ REPO: Successfully created post with ID: ${post.id}');
        return Right(post);
      } else {
        print('❌ REPO: Create post failed: ${response.message}');
        return Left(ServerFailure(response.message ?? 'Failed to create post'));
      }
    } on DioException catch (e) {
      print('❌ REPO: DioException in createPost: ${e.message}');
      print('❌ REPO: DioException response: ${e.response?.data}');
      return Left(_handleDioError(e));
    } catch (e) {
      print('❌ REPO: Unexpected error in createPost: $e');
      return Left(ServerFailure('Unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, Post>> updatePost({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      print('📡 REPO: Updating post with ID: $id');
      final request = CreatePostRequest(title: title, body: body);
      final response = await _apiClient.updatePost(id, request);

      if (response.success && response.data != null) {
        final postModel = PostModel.fromJson(response.data as Map<String, dynamic>);
        final post = postModel.toEntity();
        print('✅ REPO: Successfully updated post: ${post.title}');
        return Right(post);
      } else {
        return Left(ServerFailure(response.message ?? 'Failed to update post'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deletePost(int id) async {
    try {
      print('📡 REPO: Deleting post with ID: $id');
      final response = await _apiClient.deletePost(id);

      // Check if response indicates success
      if (response['success'] == true || response.containsKey('message')) {
        print('✅ REPO: Successfully deleted post with ID: $id');
        return const Right(null);
      } else {
        return Left(ServerFailure(response['message'] ?? 'Failed to delete post'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred: $e'));
    }
  }

  Failure _handleDioError(DioException e) {
    print('🔧 REPO: Handling DioException - Type: ${e.type}');
    print('🔧 REPO: Status Code: ${e.response?.statusCode}');
    print('🔧 REPO: Response Data: ${e.response?.data}');

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return const NetworkFailure('Connection timeout');
    } else if (e.type == DioExceptionType.connectionError) {
      return const NetworkFailure('No internet connection');
    } else if (e.response != null) {
      final statusCode = e.response!.statusCode ?? 0;
      final message = e.response!.data?['message'] ?? e.message ?? 'Server error';

      if (statusCode >= 400 && statusCode < 500) {
        return ValidationFailure(message, statusCode: statusCode);
      } else {
        return ServerFailure(message, statusCode: statusCode);
      }
    }

    return ServerFailure(e.message ?? 'Unknown error occurred');
  }
}
