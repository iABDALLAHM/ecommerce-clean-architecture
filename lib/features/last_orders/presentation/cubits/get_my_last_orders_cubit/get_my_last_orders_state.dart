import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_entity/order_entity.dart';

abstract class GetMyLastOrdersState {}

final class GetMyLastOrdersInitialState extends GetMyLastOrdersState {}

final class GetMyLastOrdersSuccessState extends GetMyLastOrdersState {
  final List<OrderEntity> listOfOrders;

  GetMyLastOrdersSuccessState({required this.listOfOrders});
}

final class GetMyLastOrdersFailureState extends GetMyLastOrdersState {
  final String errorMessage;

  GetMyLastOrdersFailureState({required this.errorMessage});
}

final class GetMyLastOrdersEmptyState extends GetMyLastOrdersState {}

final class GetMyLastOrdersLoadingState extends GetMyLastOrdersState {}
