// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'posts_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PostsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostsEventCopyWith<$Res> {
  factory $PostsEventCopyWith(
          PostsEvent value, $Res Function(PostsEvent) then) =
      _$PostsEventCopyWithImpl<$Res, PostsEvent>;
}

/// @nodoc
class _$PostsEventCopyWithImpl<$Res, $Val extends PostsEvent>
    implements $PostsEventCopyWith<$Res> {
  _$PostsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadPostsImplCopyWith<$Res> {
  factory _$$LoadPostsImplCopyWith(
          _$LoadPostsImpl value, $Res Function(_$LoadPostsImpl) then) =
      __$$LoadPostsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? page, int? limit});
}

/// @nodoc
class __$$LoadPostsImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$LoadPostsImpl>
    implements _$$LoadPostsImplCopyWith<$Res> {
  __$$LoadPostsImplCopyWithImpl(
      _$LoadPostsImpl _value, $Res Function(_$LoadPostsImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$LoadPostsImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$LoadPostsImpl implements LoadPosts {
  const _$LoadPostsImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'PostsEvent.loadPosts(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadPostsImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadPostsImplCopyWith<_$LoadPostsImpl> get copyWith =>
      __$$LoadPostsImplCopyWithImpl<_$LoadPostsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return loadPosts(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return loadPosts?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (loadPosts != null) {
      return loadPosts(page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return loadPosts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return loadPosts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (loadPosts != null) {
      return loadPosts(this);
    }
    return orElse();
  }
}

abstract class LoadPosts implements PostsEvent {
  const factory LoadPosts({final int? page, final int? limit}) =
      _$LoadPostsImpl;

  int? get page;
  int? get limit;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadPostsImplCopyWith<_$LoadPostsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadPostImplCopyWith<$Res> {
  factory _$$LoadPostImplCopyWith(
          _$LoadPostImpl value, $Res Function(_$LoadPostImpl) then) =
      __$$LoadPostImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$LoadPostImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$LoadPostImpl>
    implements _$$LoadPostImplCopyWith<$Res> {
  __$$LoadPostImplCopyWithImpl(
      _$LoadPostImpl _value, $Res Function(_$LoadPostImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$LoadPostImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LoadPostImpl implements LoadPost {
  const _$LoadPostImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'PostsEvent.loadPost(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadPostImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadPostImplCopyWith<_$LoadPostImpl> get copyWith =>
      __$$LoadPostImplCopyWithImpl<_$LoadPostImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return loadPost(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return loadPost?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (loadPost != null) {
      return loadPost(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return loadPost(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return loadPost?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (loadPost != null) {
      return loadPost(this);
    }
    return orElse();
  }
}

abstract class LoadPost implements PostsEvent {
  const factory LoadPost(final int id) = _$LoadPostImpl;

  int get id;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadPostImplCopyWith<_$LoadPostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreatePostImplCopyWith<$Res> {
  factory _$$CreatePostImplCopyWith(
          _$CreatePostImpl value, $Res Function(_$CreatePostImpl) then) =
      __$$CreatePostImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String title, String body, int? userId});
}

/// @nodoc
class __$$CreatePostImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$CreatePostImpl>
    implements _$$CreatePostImplCopyWith<$Res> {
  __$$CreatePostImplCopyWithImpl(
      _$CreatePostImpl _value, $Res Function(_$CreatePostImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? body = null,
    Object? userId = freezed,
  }) {
    return _then(_$CreatePostImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$CreatePostImpl implements CreatePost {
  const _$CreatePostImpl(
      {required this.title, required this.body, this.userId});

  @override
  final String title;
  @override
  final String body;
  @override
  final int? userId;

  @override
  String toString() {
    return 'PostsEvent.createPost(title: $title, body: $body, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreatePostImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, body, userId);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreatePostImplCopyWith<_$CreatePostImpl> get copyWith =>
      __$$CreatePostImplCopyWithImpl<_$CreatePostImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return createPost(title, body, userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return createPost?.call(title, body, userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (createPost != null) {
      return createPost(title, body, userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return createPost(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return createPost?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (createPost != null) {
      return createPost(this);
    }
    return orElse();
  }
}

abstract class CreatePost implements PostsEvent {
  const factory CreatePost(
      {required final String title,
      required final String body,
      final int? userId}) = _$CreatePostImpl;

  String get title;
  String get body;
  int? get userId;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreatePostImplCopyWith<_$CreatePostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatePostImplCopyWith<$Res> {
  factory _$$UpdatePostImplCopyWith(
          _$UpdatePostImpl value, $Res Function(_$UpdatePostImpl) then) =
      __$$UpdatePostImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id, String title, String body});
}

/// @nodoc
class __$$UpdatePostImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$UpdatePostImpl>
    implements _$$UpdatePostImplCopyWith<$Res> {
  __$$UpdatePostImplCopyWithImpl(
      _$UpdatePostImpl _value, $Res Function(_$UpdatePostImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? body = null,
  }) {
    return _then(_$UpdatePostImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UpdatePostImpl implements UpdatePost {
  const _$UpdatePostImpl(
      {required this.id, required this.title, required this.body});

  @override
  final int id;
  @override
  final String title;
  @override
  final String body;

  @override
  String toString() {
    return 'PostsEvent.updatePost(id: $id, title: $title, body: $body)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePostImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, title, body);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePostImplCopyWith<_$UpdatePostImpl> get copyWith =>
      __$$UpdatePostImplCopyWithImpl<_$UpdatePostImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return updatePost(id, title, body);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return updatePost?.call(id, title, body);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (updatePost != null) {
      return updatePost(id, title, body);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return updatePost(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return updatePost?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (updatePost != null) {
      return updatePost(this);
    }
    return orElse();
  }
}

abstract class UpdatePost implements PostsEvent {
  const factory UpdatePost(
      {required final int id,
      required final String title,
      required final String body}) = _$UpdatePostImpl;

  int get id;
  String get title;
  String get body;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePostImplCopyWith<_$UpdatePostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeletePostImplCopyWith<$Res> {
  factory _$$DeletePostImplCopyWith(
          _$DeletePostImpl value, $Res Function(_$DeletePostImpl) then) =
      __$$DeletePostImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$DeletePostImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$DeletePostImpl>
    implements _$$DeletePostImplCopyWith<$Res> {
  __$$DeletePostImplCopyWithImpl(
      _$DeletePostImpl _value, $Res Function(_$DeletePostImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$DeletePostImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$DeletePostImpl implements DeletePost {
  const _$DeletePostImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'PostsEvent.deletePost(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeletePostImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeletePostImplCopyWith<_$DeletePostImpl> get copyWith =>
      __$$DeletePostImplCopyWithImpl<_$DeletePostImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return deletePost(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return deletePost?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (deletePost != null) {
      return deletePost(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return deletePost(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return deletePost?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (deletePost != null) {
      return deletePost(this);
    }
    return orElse();
  }
}

abstract class DeletePost implements PostsEvent {
  const factory DeletePost(final int id) = _$DeletePostImpl;

  int get id;

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeletePostImplCopyWith<_$DeletePostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshPostsImplCopyWith<$Res> {
  factory _$$RefreshPostsImplCopyWith(
          _$RefreshPostsImpl value, $Res Function(_$RefreshPostsImpl) then) =
      __$$RefreshPostsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshPostsImplCopyWithImpl<$Res>
    extends _$PostsEventCopyWithImpl<$Res, _$RefreshPostsImpl>
    implements _$$RefreshPostsImplCopyWith<$Res> {
  __$$RefreshPostsImplCopyWithImpl(
      _$RefreshPostsImpl _value, $Res Function(_$RefreshPostsImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshPostsImpl implements RefreshPosts {
  const _$RefreshPostsImpl();

  @override
  String toString() {
    return 'PostsEvent.refreshPosts()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshPostsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) loadPosts,
    required TResult Function(int id) loadPost,
    required TResult Function(String title, String body, int? userId)
        createPost,
    required TResult Function(int id, String title, String body) updatePost,
    required TResult Function(int id) deletePost,
    required TResult Function() refreshPosts,
  }) {
    return refreshPosts();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? loadPosts,
    TResult? Function(int id)? loadPost,
    TResult? Function(String title, String body, int? userId)? createPost,
    TResult? Function(int id, String title, String body)? updatePost,
    TResult? Function(int id)? deletePost,
    TResult? Function()? refreshPosts,
  }) {
    return refreshPosts?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? loadPosts,
    TResult Function(int id)? loadPost,
    TResult Function(String title, String body, int? userId)? createPost,
    TResult Function(int id, String title, String body)? updatePost,
    TResult Function(int id)? deletePost,
    TResult Function()? refreshPosts,
    required TResult orElse(),
  }) {
    if (refreshPosts != null) {
      return refreshPosts();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosts value) loadPosts,
    required TResult Function(LoadPost value) loadPost,
    required TResult Function(CreatePost value) createPost,
    required TResult Function(UpdatePost value) updatePost,
    required TResult Function(DeletePost value) deletePost,
    required TResult Function(RefreshPosts value) refreshPosts,
  }) {
    return refreshPosts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosts value)? loadPosts,
    TResult? Function(LoadPost value)? loadPost,
    TResult? Function(CreatePost value)? createPost,
    TResult? Function(UpdatePost value)? updatePost,
    TResult? Function(DeletePost value)? deletePost,
    TResult? Function(RefreshPosts value)? refreshPosts,
  }) {
    return refreshPosts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosts value)? loadPosts,
    TResult Function(LoadPost value)? loadPost,
    TResult Function(CreatePost value)? createPost,
    TResult Function(UpdatePost value)? updatePost,
    TResult Function(DeletePost value)? deletePost,
    TResult Function(RefreshPosts value)? refreshPosts,
    required TResult orElse(),
  }) {
    if (refreshPosts != null) {
      return refreshPosts(this);
    }
    return orElse();
  }
}

abstract class RefreshPosts implements PostsEvent {
  const factory RefreshPosts() = _$RefreshPostsImpl;
}
