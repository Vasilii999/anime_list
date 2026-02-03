import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grafql/domain/datasource/anime_list_datasource.dart';
import 'package:grafql/presentation/page/home_page/bloc/anime_list_cubit.dart';
import 'package:grafql/presentation/splash_screen/splash_screen.dart';
import 'package:grafql/utils/alias/alias.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AnimeListCubit(dataSource: di.get<AnimeListDataSource>()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AnimeApp',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
          appBarTheme: AppBarTheme(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
