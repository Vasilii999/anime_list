import 'package:grafql/domain/datasource/anime_list_datasource.dart';
import 'package:grafql/gen/anime_list.graphql.dart';
import 'package:graphql_flutter/graphql_flutter.dart';


class AnimeList implements AnimeListDataSource {
  final GraphQLClient client;

  AnimeList({required this.client});

  @override
  Future<Query$AnimeList> getAnimeList({required int page}) async {
    final result = await client.query(
      QueryOptions(
        document: documentNodeQueryAnimeList,
        variables: {'page': page},
      ),
    );
    if (result.hasException) {
      throw result.exception!;
    }

    if (result.data == null) {
      throw Exception('Server returned no data');
    }

    final data = result.data;

    final parsed = Query$AnimeList.fromJson(data!);

    return parsed;
  }
}
