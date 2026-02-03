import 'package:flutter/material.dart';
import 'package:grafql/domain/datasource/anime_list_datasource.dart';
import 'package:grafql/utils/alias/alias.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'data/datasource/api/anime_list.dart';
import 'graphql/graph_ql_client.dart';
import 'presentation/application/application.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initModules();

  //debugPaintSizeEnabled = true;
  //debugPaintLayerBordersEnabled = true;
  runApp(const Application());
}

Future<void> initModules() async {
  await initHiveForFlutter();
  await initDIs();
}

Future<void> initDIs() async {
  di.registerSingleton<GraphQLClient>(client);
  di.registerSingleton<AnimeListDataSource>(AnimeList(client: di.get<GraphQLClient>()));
}

