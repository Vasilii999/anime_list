import 'package:grafql/utils/presentation_export.dart';
import 'package:grafql/presentation/page/home_page/widgets/anime_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<AnimeListCubit>().loadNextPage();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<AnimeListCubit>().loadNextPage();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Anime List'),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        child: BlocBuilder<AnimeListCubit, AnimeListState>(
          builder: (context, state) {
            if (state.eventState == EventState.loading &&
                state.animeList.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.eventState == EventState.error &&
                state.animeList.isEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Text('Ошибка загрузки данных, повторите попытку'),
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<AnimeListCubit>().loadNextPage();
                    },
                    child: Text('Повторить'),
                  ),
                ],
              );
            }
            if (state.animeList.isEmpty) {
              return Center(child: Text(state.message.toString()));
            }
            final items = state.animeList;
            return ListView.separated(
              padding: EdgeInsets.only(bottom: 50,top: 16),
              controller: _scrollController,
              itemCount: items.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemBuilder: (context, index) {
                if (index >= items.length) {
                  if (state.eventState == EventState.error &&
                      state.hasMore) {
                    return Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Ошибка загрузки данных, повторите попытку',
                            ),
                            TextButton(
                              onPressed: () {
                                context
                                    .read<AnimeListCubit>()
                                    .loadNextPage();
                              },
                              child: Text('Повторить'),
                            ),
                          ],
                        ),
                      ],
                    );
                  }
                  if (state.eventState == EventState.loading) {
                    return Column(
                      children: [
                        Center(child: CircularProgressIndicator()),
                        SizedBox(height: 16),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                }
                final item = items[index];
                if (item == null) {
                  return const SizedBox.shrink();
                }
                return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AnimePage(
                               anime: item,
                            ),
                          ),
                        );
                      },
                      child: Hero(
                        tag: item.id,
                        child: AnimeCard(anime: item),
                      ),
                    );
              },
            );
          },
        ),
      ),
    );
  }
}
