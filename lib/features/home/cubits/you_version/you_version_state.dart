part of 'you_version_cubit.dart';

@immutable
class YouVersionState extends Equatable {
  final bool? isLoading;
  final String? errorMessage;
  final String? verseId;
  final PassageResponse? passage;
  const YouVersionState({
    this.isLoading,
    this.errorMessage,
    this.verseId,
    this.passage,
  });

  YouVersionState copyWith({
    bool? isLoading,
    String? errorMessage,
    String? verseId,
    PassageResponse? passage,
  }) {
    return YouVersionState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      verseId: verseId ?? this.verseId,
      passage: passage ?? this.passage,
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, verseId, passage];
}

final class YouVersionInitial extends YouVersionState {
  const YouVersionInitial();
}
