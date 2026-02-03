import 'package:grafql/utils/presentation_export.dart';
part 'anime_list_state.freezed.dart';

@freezed
abstract class AnimeListState  with _$AnimeListState {
  const factory AnimeListState({
    @Default(EventState.initial) EventState eventState,
    @Default(1) int page,
    @Default([]) List<Query$AnimeList$Page$media?> animeList,
    String? message,
    @Default(true)bool hasMore,
  }) = _AnimeListState;

}