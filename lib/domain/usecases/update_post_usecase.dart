import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/post.dart';
import '../repositories/post_repository.dart';

@injectable
class UpdatePostUseCase implements UseCase<Post, UpdatePostParams> {
  final PostRepository repository;

  UpdatePostUseCase(this.repository);

  @override
  Future<Either<Failure, Post>> call(UpdatePostParams params) async {
    print('USE CASE: UpdatePostUseCase called for ID: ${params.id}');
    return await repository.updatePost(
      id: params.id,
      title: params.title,
      body: params.body,
    );
  }
}

class UpdatePostParams {
  final int id;
  final String title;
  final String body;

  UpdatePostParams({
    required this.id,
    required this.title,
    required this.body,
  });
}
