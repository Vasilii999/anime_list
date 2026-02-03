import 'package:graphql_flutter/graphql_flutter.dart';

final HttpLink httpLink = HttpLink('https://graphql.anilist.co');

final GraphQLClient client = GraphQLClient(
  link: httpLink,
  cache: GraphQLCache(store: InMemoryStore()),
);
