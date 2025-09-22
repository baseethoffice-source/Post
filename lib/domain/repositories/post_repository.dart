import 'package:dartz/dartz.dart';
import '../entities/post.dart';
import '../../core/error/failures.dart';

abstract class PostRepository {
  Future<Either<Failure, List<Post>>> getPosts({int? page, int? limit});
  Future<Either<Failure, Post>> getPost(int id);
  Future<Either<Failure, Post>> createPost({
    required String title,
    required String body,
    int? userId,
  });
  Future<Either<Failure, Post>> updatePost({
    required int id,
    required String title,
    required String body,
  });
  Future<Either<Failure, void>> deletePost(int id);
}