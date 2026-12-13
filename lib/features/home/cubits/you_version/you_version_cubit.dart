import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:goal_reports/features/home/models/passage_response.dart';
import 'package:goal_reports/features/home/service/you_version_service.dart';
import 'package:meta/meta.dart';

part 'you_version_state.dart';

class YouVersionCubit extends Cubit<YouVersionState> {
  final YouVersionService _youVersionService;
  YouVersionCubit({YouVersionService? youVersionService})
    : _youVersionService = youVersionService ?? YouVersionService(),
      super(YouVersionInitial());

  Future<void> getVerseOfTheDay(int day) async {
    emit(YouVersionState(isLoading: true));
    final PassageResponse? response = await _youVersionService.getVerseOfTheDay(
      day: day,
    );
    if (response == null) {
      emit(
        state.copyWith(
          errorMessage: 'Failed to fetch verse of the day.',
          isLoading: false,
        ),
      );
    } else {
      emit(state.copyWith(isLoading: false, passage: response));
    }
  }
}
