import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/post.dart';
import '../repositories/post_repository.dart';

@injectable
class GetPostUseCase implements UseCase<Post, GetPostParams> {
  final PostRepository repository;

  GetPostUseCase(this.repository);

  @override
  Future<Either<Failure, Post>> call(GetPostParams params) async {
    print('USE CASE: GetPostUseCase called for ID: ${params.id}');
    return await repository.getPost(params.id);
  }
}

class GetPostParams {
  final int id;

  GetPostParams({required this.id});
}