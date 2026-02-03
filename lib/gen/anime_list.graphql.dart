import 'package:gql/ast.dart';

class Variables$Query$AnimeList {
  factory Variables$Query$AnimeList({required int page}) =>
      Variables$Query$AnimeList._({r'page': page});

  Variables$Query$AnimeList._(this._$data);

  factory Variables$Query$AnimeList.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$page = data['page'];
    result$data['page'] = (l$page as int);
    return Variables$Query$AnimeList._(result$data);
  }

  Map<String, dynamic> _$data;

  int get page => (_$data['page'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$page = page;
    result$data['page'] = l$page;
    return result$data;
  }

  CopyWith$Variables$Query$AnimeList<Variables$Query$AnimeList> get copyWith =>
      CopyWith$Variables$Query$AnimeList(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$AnimeList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (l$page != lOther$page) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$page = page;
    return Object.hashAll([l$page]);
  }
}

abstract class CopyWith$Variables$Query$AnimeList<TRes> {
  factory CopyWith$Variables$Query$AnimeList(
    Variables$Query$AnimeList instance,
    TRes Function(Variables$Query$AnimeList) then,
  ) = _CopyWithImpl$Variables$Query$AnimeList;

  factory CopyWith$Variables$Query$AnimeList.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$AnimeList;

  TRes call({int? page});
}

class _CopyWithImpl$Variables$Query$AnimeList<TRes>
    implements CopyWith$Variables$Query$AnimeList<TRes> {
  _CopyWithImpl$Variables$Query$AnimeList(this._instance, this._then);

  final Variables$Query$AnimeList _instance;

  final TRes Function(Variables$Query$AnimeList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? page = _undefined}) => _then(
    Variables$Query$AnimeList._({
      ..._instance._$data,
      if (page != _undefined && page != null) 'page': (page as int),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$AnimeList<TRes>
    implements CopyWith$Variables$Query$AnimeList<TRes> {
  _CopyWithStubImpl$Variables$Query$AnimeList(this._res);

  TRes _res;

  call({int? page}) => _res;
}

class Query$AnimeList {
  Query$AnimeList({this.Page, this.$__typename = 'Query'});

  factory Query$AnimeList.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$AnimeList(
      Page: l$Page == null
          ? null
          : Query$AnimeList$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$AnimeList$Page? Page;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$Page = Page;
    _resultData['Page'] = l$Page?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$Page = Page;
    final l$$__typename = $__typename;
    return Object.hashAll([l$Page, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$AnimeList || runtimeType != other.runtimeType) {
      return false;
    }
    final l$Page = Page;
    final lOther$Page = other.Page;
    if (l$Page != lOther$Page) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$AnimeList on Query$AnimeList {
  CopyWith$Query$AnimeList<Query$AnimeList> get copyWith =>
      CopyWith$Query$AnimeList(this, (i) => i);
}

abstract class CopyWith$Query$AnimeList<TRes> {
  factory CopyWith$Query$AnimeList(
    Query$AnimeList instance,
    TRes Function(Query$AnimeList) then,
  ) = _CopyWithImpl$Query$AnimeList;

  factory CopyWith$Query$AnimeList.stub(TRes res) =
      _CopyWithStubImpl$Query$AnimeList;

  TRes call({Query$AnimeList$Page? Page, String? $__typename});
  CopyWith$Query$AnimeList$Page<TRes> get Page;
}

class _CopyWithImpl$Query$AnimeList<TRes>
    implements CopyWith$Query$AnimeList<TRes> {
  _CopyWithImpl$Query$AnimeList(this._instance, this._then);

  final Query$AnimeList _instance;

  final TRes Function(Query$AnimeList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$AnimeList(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$AnimeList$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$AnimeList$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$AnimeList$Page.stub(_then(_instance))
        : CopyWith$Query$AnimeList$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$AnimeList<TRes>
    implements CopyWith$Query$AnimeList<TRes> {
  _CopyWithStubImpl$Query$AnimeList(this._res);

  TRes _res;

  call({Query$AnimeList$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$AnimeList$Page<TRes> get Page =>
      CopyWith$Query$AnimeList$Page.stub(_res);
}

const documentNodeQueryAnimeList = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'AnimeList'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'Page'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
              ArgumentNode(
                name: NameNode(value: 'perPage'),
                value: IntValueNode(value: '10'),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'media'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'type'),
                      value: EnumValueNode(name: NameNode(value: 'ANIME')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'format'),
                      value: EnumValueNode(name: NameNode(value: 'TV')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'title'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'romaji'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'native'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'bannerImage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'genres'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);

class Query$AnimeList$Page {
  Query$AnimeList$Page({this.pageInfo, this.media, this.$__typename = 'Page'});

  factory Query$AnimeList$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$media = json['media'];
    final l$$__typename = json['__typename'];
    return Query$AnimeList$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Query$AnimeList$Page$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      media: (l$media as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Query$AnimeList$Page$media.fromJson(
                    (e as Map<String, dynamic>),
                  ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$AnimeList$Page$pageInfo? pageInfo;

  final List<Query$AnimeList$Page$media?>? media;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$media = media;
    _resultData['media'] = l$media?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$media = media;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$media == null ? null : Object.hashAll(l$media.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$AnimeList$Page || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$media = media;
    final lOther$media = other.media;
    if (l$media != null && lOther$media != null) {
      if (l$media.length != lOther$media.length) {
        return false;
      }
      for (int i = 0; i < l$media.length; i++) {
        final l$media$entry = l$media[i];
        final lOther$media$entry = lOther$media[i];
        if (l$media$entry != lOther$media$entry) {
          return false;
        }
      }
    } else if (l$media != lOther$media) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$AnimeList$Page on Query$AnimeList$Page {
  CopyWith$Query$AnimeList$Page<Query$AnimeList$Page> get copyWith =>
      CopyWith$Query$AnimeList$Page(this, (i) => i);
}

abstract class CopyWith$Query$AnimeList$Page<TRes> {
  factory CopyWith$Query$AnimeList$Page(
    Query$AnimeList$Page instance,
    TRes Function(Query$AnimeList$Page) then,
  ) = _CopyWithImpl$Query$AnimeList$Page;

  factory CopyWith$Query$AnimeList$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$AnimeList$Page;

  TRes call({
    Query$AnimeList$Page$pageInfo? pageInfo,
    List<Query$AnimeList$Page$media?>? media,
    String? $__typename,
  });
  CopyWith$Query$AnimeList$Page$pageInfo<TRes> get pageInfo;
  TRes media(
    Iterable<Query$AnimeList$Page$media?>? Function(
      Iterable<
        CopyWith$Query$AnimeList$Page$media<Query$AnimeList$Page$media>?
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$AnimeList$Page<TRes>
    implements CopyWith$Query$AnimeList$Page<TRes> {
  _CopyWithImpl$Query$AnimeList$Page(this._instance, this._then);

  final Query$AnimeList$Page _instance;

  final TRes Function(Query$AnimeList$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? media = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$AnimeList$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$AnimeList$Page$pageInfo?),
      media: media == _undefined
          ? _instance.media
          : (media as List<Query$AnimeList$Page$media?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$AnimeList$Page$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$AnimeList$Page$pageInfo.stub(_then(_instance))
        : CopyWith$Query$AnimeList$Page$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }

  TRes media(
    Iterable<Query$AnimeList$Page$media?>? Function(
      Iterable<
        CopyWith$Query$AnimeList$Page$media<Query$AnimeList$Page$media>?
      >?,
    )
    _fn,
  ) => call(
    media: _fn(
      _instance.media?.map(
        (e) =>
            e == null ? null : CopyWith$Query$AnimeList$Page$media(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$AnimeList$Page<TRes>
    implements CopyWith$Query$AnimeList$Page<TRes> {
  _CopyWithStubImpl$Query$AnimeList$Page(this._res);

  TRes _res;

  call({
    Query$AnimeList$Page$pageInfo? pageInfo,
    List<Query$AnimeList$Page$media?>? media,
    String? $__typename,
  }) => _res;

  CopyWith$Query$AnimeList$Page$pageInfo<TRes> get pageInfo =>
      CopyWith$Query$AnimeList$Page$pageInfo.stub(_res);

  media(_fn) => _res;
}

class Query$AnimeList$Page$pageInfo {
  Query$AnimeList$Page$pageInfo({
    this.hasNextPage,
    this.$__typename = 'PageInfo',
  });

  factory Query$AnimeList$Page$pageInfo.fromJson(Map<String, dynamic> json) {
    final l$hasNextPage = json['hasNextPage'];
    final l$$__typename = json['__typename'];
    return Query$AnimeList$Page$pageInfo(
      hasNextPage: (l$hasNextPage as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final bool? hasNextPage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$hasNextPage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$AnimeList$Page$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$AnimeList$Page$pageInfo
    on Query$AnimeList$Page$pageInfo {
  CopyWith$Query$AnimeList$Page$pageInfo<Query$AnimeList$Page$pageInfo>
  get copyWith => CopyWith$Query$AnimeList$Page$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$AnimeList$Page$pageInfo<TRes> {
  factory CopyWith$Query$AnimeList$Page$pageInfo(
    Query$AnimeList$Page$pageInfo instance,
    TRes Function(Query$AnimeList$Page$pageInfo) then,
  ) = _CopyWithImpl$Query$AnimeList$Page$pageInfo;

  factory CopyWith$Query$AnimeList$Page$pageInfo.stub(TRes res) =
      _CopyWithStubImpl$Query$AnimeList$Page$pageInfo;

  TRes call({bool? hasNextPage, String? $__typename});
}

class _CopyWithImpl$Query$AnimeList$Page$pageInfo<TRes>
    implements CopyWith$Query$AnimeList$Page$pageInfo<TRes> {
  _CopyWithImpl$Query$AnimeList$Page$pageInfo(this._instance, this._then);

  final Query$AnimeList$Page$pageInfo _instance;

  final TRes Function(Query$AnimeList$Page$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? hasNextPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$AnimeList$Page$pageInfo(
      hasNextPage: hasNextPage == _undefined
          ? _instance.hasNextPage
          : (hasNextPage as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$AnimeList$Page$pageInfo<TRes>
    implements CopyWith$Query$AnimeList$Page$pageInfo<TRes> {
  _CopyWithStubImpl$Query$AnimeList$Page$pageInfo(this._res);

  TRes _res;

  call({bool? hasNextPage, String? $__typename}) => _res;
}

class Query$AnimeList$Page$media {
  Query$AnimeList$Page$media({
    required this.id,
    this.title,
    this.bannerImage,
    this.genres,
    this.$__typename = 'Media',
  });

  factory Query$AnimeList$Page$media.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$bannerImage = json['bannerImage'];
    final l$genres = json['genres'];
    final l$$__typename = json['__typename'];
    return Query$AnimeList$Page$media(
      id: (l$id as int),
      title: l$title == null
          ? null
          : Query$AnimeList$Page$media$title.fromJson(
              (l$title as Map<String, dynamic>),
            ),
      bannerImage: (l$bannerImage as String?),
      genres: (l$genres as List<dynamic>?)?.map((e) => (e as String?)).toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final int id;

  final Query$AnimeList$Page$media$title? title;

  final String? bannerImage;

  final List<String?>? genres;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title?.toJson();
    final l$bannerImage = bannerImage;
    _resultData['bannerImage'] = l$bannerImage;
    final l$genres = genres;
    _resultData['genres'] = l$genres?.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$bannerImage = bannerImage;
    final l$genres = genres;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      l$bannerImage,
      l$genres == null ? null : Object.hashAll(l$genres.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$AnimeList$Page$media ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$bannerImage = bannerImage;
    final lOther$bannerImage = other.bannerImage;
    if (l$bannerImage != lOther$bannerImage) {
      return false;
    }
    final l$genres = genres;
    final lOther$genres = other.genres;
    if (l$genres != null && lOther$genres != null) {
      if (l$genres.length != lOther$genres.length) {
        return false;
      }
      for (int i = 0; i < l$genres.length; i++) {
        final l$genres$entry = l$genres[i];
        final lOther$genres$entry = lOther$genres[i];
        if (l$genres$entry != lOther$genres$entry) {
          return false;
        }
      }
    } else if (l$genres != lOther$genres) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$AnimeList$Page$media
    on Query$AnimeList$Page$media {
  CopyWith$Query$AnimeList$Page$media<Query$AnimeList$Page$media>
  get copyWith => CopyWith$Query$AnimeList$Page$media(this, (i) => i);
}

abstract class CopyWith$Query$AnimeList$Page$media<TRes> {
  factory CopyWith$Query$AnimeList$Page$media(
    Query$AnimeList$Page$media instance,
    TRes Function(Query$AnimeList$Page$media) then,
  ) = _CopyWithImpl$Query$AnimeList$Page$media;

  factory CopyWith$Query$AnimeList$Page$media.stub(TRes res) =
      _CopyWithStubImpl$Query$AnimeList$Page$media;

  TRes call({
    int? id,
    Query$AnimeList$Page$media$title? title,
    String? bannerImage,
    List<String?>? genres,
    String? $__typename,
  });
  CopyWith$Query$AnimeList$Page$media$title<TRes> get title;
}

class _CopyWithImpl$Query$AnimeList$Page$media<TRes>
    implements CopyWith$Query$AnimeList$Page$media<TRes> {
  _CopyWithImpl$Query$AnimeList$Page$media(this._instance, this._then);

  final Query$AnimeList$Page$media _instance;

  final TRes Function(Query$AnimeList$Page$media) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? bannerImage = _undefined,
    Object? genres = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$AnimeList$Page$media(
      id: id == _undefined || id == null ? _instance.id : (id as int),
      title: title == _undefined
          ? _instance.title
          : (title as Query$AnimeList$Page$media$title?),
      bannerImage: bannerImage == _undefined
          ? _instance.bannerImage
          : (bannerImage as String?),
      genres: genres == _undefined
          ? _instance.genres
          : (genres as List<String?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$AnimeList$Page$media$title<TRes> get title {
    final local$title = _instance.title;
    return local$title == null
        ? CopyWith$Query$AnimeList$Page$media$title.stub(_then(_instance))
        : CopyWith$Query$AnimeList$Page$media$title(
            local$title,
            (e) => call(title: e),
          );
  }
}

class _CopyWithStubImpl$Query$AnimeList$Page$media<TRes>
    implements CopyWith$Query$AnimeList$Page$media<TRes> {
  _CopyWithStubImpl$Query$AnimeList$Page$media(this._res);

  TRes _res;

  call({
    int? id,
    Query$AnimeList$Page$media$title? title,
    String? bannerImage,
    List<String?>? genres,
    String? $__typename,
  }) => _res;

  CopyWith$Query$AnimeList$Page$media$title<TRes> get title =>
      CopyWith$Query$AnimeList$Page$media$title.stub(_res);
}

class Query$AnimeList$Page$media$title {
  Query$AnimeList$Page$media$title({
    this.romaji,
    this.native,
    this.$__typename = 'MediaTitle',
  });

  factory Query$AnimeList$Page$media$title.fromJson(Map<String, dynamic> json) {
    final l$romaji = json['romaji'];
    final l$native = json['native'];
    final l$$__typename = json['__typename'];
    return Query$AnimeList$Page$media$title(
      romaji: (l$romaji as String?),
      native: (l$native as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? romaji;

  final String? native;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$romaji = romaji;
    _resultData['romaji'] = l$romaji;
    final l$native = native;
    _resultData['native'] = l$native;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$romaji = romaji;
    final l$native = native;
    final l$$__typename = $__typename;
    return Object.hashAll([l$romaji, l$native, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$AnimeList$Page$media$title ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$romaji = romaji;
    final lOther$romaji = other.romaji;
    if (l$romaji != lOther$romaji) {
      return false;
    }
    final l$native = native;
    final lOther$native = other.native;
    if (l$native != lOther$native) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$AnimeList$Page$media$title
    on Query$AnimeList$Page$media$title {
  CopyWith$Query$AnimeList$Page$media$title<Query$AnimeList$Page$media$title>
  get copyWith => CopyWith$Query$AnimeList$Page$media$title(this, (i) => i);
}

abstract class CopyWith$Query$AnimeList$Page$media$title<TRes> {
  factory CopyWith$Query$AnimeList$Page$media$title(
    Query$AnimeList$Page$media$title instance,
    TRes Function(Query$AnimeList$Page$media$title) then,
  ) = _CopyWithImpl$Query$AnimeList$Page$media$title;

  factory CopyWith$Query$AnimeList$Page$media$title.stub(TRes res) =
      _CopyWithStubImpl$Query$AnimeList$Page$media$title;

  TRes call({String? romaji, String? native, String? $__typename});
}

class _CopyWithImpl$Query$AnimeList$Page$media$title<TRes>
    implements CopyWith$Query$AnimeList$Page$media$title<TRes> {
  _CopyWithImpl$Query$AnimeList$Page$media$title(this._instance, this._then);

  final Query$AnimeList$Page$media$title _instance;

  final TRes Function(Query$AnimeList$Page$media$title) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? romaji = _undefined,
    Object? native = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$AnimeList$Page$media$title(
      romaji: romaji == _undefined ? _instance.romaji : (romaji as String?),
      native: native == _undefined ? _instance.native : (native as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$AnimeList$Page$media$title<TRes>
    implements CopyWith$Query$AnimeList$Page$media$title<TRes> {
  _CopyWithStubImpl$Query$AnimeList$Page$media$title(this._res);

  TRes _res;

  call({String? romaji, String? native, String? $__typename}) => _res;
}
