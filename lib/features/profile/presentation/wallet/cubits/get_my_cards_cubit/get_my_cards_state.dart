abstract class GetMyCardsState {}

final class InitialGetMyCardsState extends GetMyCardsState {}

final class SuccessGetMyCardsState extends GetMyCardsState {
  final List cardsList;

  SuccessGetMyCardsState({required this.cardsList});
}

final class EmptyCardsState extends GetMyCardsState {}

final class FailureGetMyCardsState extends GetMyCardsState {
  final String errorMessage;

  FailureGetMyCardsState({required this.errorMessage});
}

final class LoadingGetMyCardsState extends GetMyCardsState {}
