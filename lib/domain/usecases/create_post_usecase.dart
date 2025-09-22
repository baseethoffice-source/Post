import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/post.dart';
import '../repositories/post_repository.dart';

@injectable
class CreatePostUseCase implements UseCase<Post, CreatePostParams> {
  final PostRepository repository;

  CreatePostUseCase(this.repository);

  @override
  Future<Either<Failure, Post>> call(CreatePostParams params) async {
    print('USE CASE: CreatePostUseCase called');
    print('USE CASE: Title: ${params.title}');
    print('USE CASE: Body: ${params.body.substring(0, params.body.length.clamp(0, 50))}...');

    final result = await repository.createPost(
      title: params.title,
      body: params.body,
      userId: params.userId,
    );

    return result.fold(
          (failure) {
        print(' USE CASE: CreatePostUseCase failed: ${failure.message}');
        return Left(failure);
      },
          (post) {
        print('USE CASE: CreatePostUseCase succeeded, created post with ID: ${post.id}');
        return Right(post);
      },
    );
  }
}

class CreatePostParams {
  final String title;
  final String body;
  final int? userId;

  CreatePostParams({
    required this.title,
    required this.body,
    this.userId,
  });
}