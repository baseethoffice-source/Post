import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/post_model.dart';
import '../models/api_response.dart';
import '../models/auth_response.dart';
import '../models/create_post_request.dart';
import '../models/user_model.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  // Posts endpoints
  @GET('/posts')
  Future<ApiResponse> getPosts({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  @GET('/posts/{id}')
  Future<ApiResponse> getPost(@Path('id') int id);

  @POST('/posts')
  Future<ApiResponse> createPost(@Body() CreatePostRequest request);

  @PUT('/posts/{id}')
  Future<ApiResponse> updatePost(
      @Path('id') int id,
      @Body() CreatePostRequest request,
      );

  @DELETE('/posts/{id}')
  Future<Map<String, dynamic>> deletePost(@Path('id') int id);

  // Auth endpoints
  @POST('/auth/login')
  Future<AuthResponse> login(@Body() Map<String, dynamic> credentials);

  @POST('/auth/register')
  Future<AuthResponse> register(@Body() Map<String, dynamic> userData);

  @GET('/auth/me')
  Future<ApiResponse> getMe();

  @GET('/health')
  Future<Map<String, dynamic>> healthCheck();
}