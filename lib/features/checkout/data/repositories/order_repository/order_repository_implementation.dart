import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/core/models/query_params.dart';
import 'package:ecommerce_clean_architecture/core/services/database_service/database_service.dart';
import 'package:ecommerce_clean_architecture/core/utils/backend_end_points.dart';
import 'package:ecommerce_clean_architecture/features/checkout/checkout.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/repositories/order_repository/orders_repository.dart';
// import 'package:ecommerce_clean_architecture/features/profile/data/models/payment_details_model/payment_details_model.dart';
// import 'package:ecommerce_clean_architecture/features/profile/domain/entities/payment_details_entity/payment_details_entity.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OrdersRepository)
class OrderRepositoryImplementation implements OrdersRepository {
  final DatabaseService databaseService;

  OrderRepositoryImplementation({required this.databaseService});

  @override
  Future<Either<Failure, void>> addOrder({
    required OrderEntity orderEntity,
  }) async {
    try {
      await databaseService.addData(
        path: BackendEndPoints.ordersCollection,
        data: OrderModel.fromEntity(orderEntity: orderEntity).toMap(),
      );
      return Right(null);
    } on CustomException catch (e) {
      log(
        "This Error in OrderRepoImplementation in add Order method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in addOrder method in OrderRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> saveAddress({
    required ShippingAddressEntity addressEntity,
  }) async {
    try {
      await databaseService.addData(
        path: BackendEndPoints.addressCollection,
        data: ShippingAddressModel.fromEntity(
          shippingAddressEntity: addressEntity,
        ).toMap(),
      );
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in saveAddress method in OrderRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> saveCardDetails({
    required dynamic cardEntity,
  }) async {
    try {
      await databaseService.addData(
        path: BackendEndPoints.cardsCollection,
        data: {},
      );
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in saveCardDetails method in OrderRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ShippingAddressEntity>>> getAddress({
    required String userId,
  }) async {
    try {
      var data = await databaseService.getQueryData(
        path: "address",
        query: QueryParams(
          conditions: [QueryCondition(field: "userId", isEqualTo: userId)],
        ),
      );
      List<ShippingAddressEntity> listOfAddress = [];
      for (var address in data) {
        listOfAddress.add(ShippingAddressModel.fromJson(address).toEntity());
      }
      return Right(listOfAddress);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getAddress method in OrderRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders({
    required String userId,
  }) async {
    try {
      var data = await databaseService.getQueryData(
        path: BackendEndPoints.ordersCollection,
        query: QueryParams(
          conditions: [QueryCondition(field: "uId", isEqualTo: userId)],
        ),
      );

      List<OrderEntity> listOfOrders = [];

      for (var order in data) {
        listOfOrders.add(OrderModel.fromJson(order).toEntity());
      }
      return Right(listOfOrders);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getOrders method in OrderRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
