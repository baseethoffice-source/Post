import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../repositories/post_repository.dart';

@injectable
class DeletePostUseCase implements UseCase<void, DeletePostParams> {
  final PostRepository repository;

  DeletePostUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeletePostParams params) async {
    print('USE CASE: DeletePostUseCase called for ID: ${params.id}');
    return await repository.deletePost(params.id);
  }
}

class DeletePostParams {
  final int id;

  DeletePostParams({required this.id});
}