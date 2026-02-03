
import 'package:grafql/gen/anime_list.graphql.dart';

abstract interface class AnimeListDataSource {
  Future<Query$AnimeList> getAnimeList({required int page});
}