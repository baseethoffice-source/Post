import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/post.dart';
import '../repositories/post_repository.dart';

@injectable
class GetPostsUseCase implements UseCase<List<Post>, GetPostsParams> {
  final PostRepository repository;

  GetPostsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Post>>> call(GetPostsParams params) async {
    print('USE CASE: GetPostsUseCase called with params: ${params.toString()}');
    final result = await repository.getPosts(
      page: params.page,
      limit: params.limit,
    );

    return result.fold(
          (failure) {
        print('USE CASE: GetPostsUseCase failed: ${failure.message}');
        return Left(failure);
      },
          (posts) {
        print('USE CASE: GetPostsUseCase succeeded with ${posts.length} posts');
        return Right(posts);
      },
    );
  }
}

class GetPostsParams {
  final int? page;
  final int? limit;

  GetPostsParams({this.page, this.limit});

  @override
  String toString() => 'GetPostsParams(page: $page, limit: $limit)';
}
