import 'package:bloc/bloc.dart';
import 'package:goal_reports/features/home/service/verse_of_the_day_service.dart';
import 'package:meta/meta.dart';

part 'verse_of_the_day_state.dart';

class VerseOfTheDayCubit extends Cubit<VerseOfTheDayState> {
  final VerseOfTheDayService _verseOfTheDayService;
  VerseOfTheDayCubit({VerseOfTheDayService? verseOfTheDayService})
    : _verseOfTheDayService = verseOfTheDayService ?? VerseOfTheDayService(),
      super(VerseOfTheDayInitial());

  Future<void> getVerseOfTheDay() async {
    await _verseOfTheDayService.getVerseOfTheDay();
  }
}
