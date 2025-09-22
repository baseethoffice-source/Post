class ApiConstants {
  static const String baseUrl = 'http://10.0.2.2:5000/api';
  static const String postsEndpoint = '/posts';
  static const String authEndpoint = '/auth';

  // Request timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Pagination
  static const int defaultPageSize = 10;
}