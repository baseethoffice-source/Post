// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/remote/api_client.dart' as _i756;
import '../../data/remote/dio_client.dart' as _i407;
import '../../data/repositories/post_repository_impl.dart' as _i704;
import '../../domain/repositories/post_repository.dart' as _i856;
import '../../domain/usecases/create_post_usecase.dart' as _i589;
import '../../domain/usecases/delete_post_usecase.dart' as _i315;
import '../../domain/usecases/get_post_usecase.dart' as _i990;
import '../../domain/usecases/get_posts_usecase.dart' as _i972;
import '../../domain/usecases/update_post_usecase.dart' as _i366;
import '../../presentation/bloc/posts/posts_bloc.dart' as _i726;
import 'register_module.dart' as _i291;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final registerModule = _$RegisterModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => registerModule.prefs,
    preResolve: true,
  );
  gh.lazySingleton<_i407.DioClient>(() => registerModule.dioClient());
  gh.lazySingleton<_i361.Dio>(() => registerModule.dio(gh<_i407.DioClient>()));
  gh.lazySingleton<_i756.ApiClient>(
      () => registerModule.apiClient(gh<_i361.Dio>()));
  gh.lazySingleton<_i856.PostRepository>(
      () => _i704.PostRepositoryImpl(gh<_i756.ApiClient>()));
  gh.factory<_i589.CreatePostUseCase>(
      () => _i589.CreatePostUseCase(gh<_i856.PostRepository>()));
  gh.factory<_i315.DeletePostUseCase>(
      () => _i315.DeletePostUseCase(gh<_i856.PostRepository>()));
  gh.factory<_i972.GetPostsUseCase>(
      () => _i972.GetPostsUseCase(gh<_i856.PostRepository>()));
  gh.factory<_i990.GetPostUseCase>(
      () => _i990.GetPostUseCase(gh<_i856.PostRepository>()));
  gh.factory<_i366.UpdatePostUseCase>(
      () => _i366.UpdatePostUseCase(gh<_i856.PostRepository>()));
  gh.factory<_i726.PostsBloc>(() => _i726.PostsBloc(
        gh<_i972.GetPostsUseCase>(),
        gh<_i990.GetPostUseCase>(),
        gh<_i589.CreatePostUseCase>(),
        gh<_i366.UpdatePostUseCase>(),
        gh<_i315.DeletePostUseCase>(),
      ));
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
