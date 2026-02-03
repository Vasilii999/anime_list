import 'package:grafql/utils/presentation_export.dart';
import 'package:grafql/domain/datasource/anime_list_datasource.dart';


class AnimeListCubit extends Cubit<AnimeListState> {
  final AnimeListDataSource dataSource;

  AnimeListCubit({AnimeListState? state, required this.dataSource})
    : super(state ?? const AnimeListState());

  Future<void> loadNextPage() async {
    if (state.eventState == EventState.loading || !state.hasMore) return;
    emit(state.copyWith(eventState: EventState.loading));
    try {
      final result = await dataSource.getAnimeList(page: state.page);
      final pageInfo = result.Page?.pageInfo;
      final resultData = result.Page?.media;
      emit(
        state.copyWith(
          eventState: EventState.data,
          hasMore: pageInfo?.hasNextPage ?? false,
          page: state.page + 1,
          animeList: [...state.animeList, ...resultData!],
        ),
      );
    } catch (e) {
      emit(state.copyWith(eventState: EventState.error, message: e.toString()));
    }
  }
}
