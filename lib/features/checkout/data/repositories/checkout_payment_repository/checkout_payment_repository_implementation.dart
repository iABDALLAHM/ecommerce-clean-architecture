import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';

import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/core/services/payment_service/stripe_service.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/repositories/checkout_payment_repository/checkout_payment_repository.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CheckoutPaymentRepository)
class CheckoutPaymentRepositoryImplementation
    implements CheckoutPaymentRepository {
  CheckoutPaymentRepositoryImplementation({required this.stripeService});

  final StripeService stripeService;

  @override
  Future<Either<Failure, String>> payWith({
    required double amount,
    required PaymentProvider paymentProvider,
    required String currency,
  }) async {
    try {
      var transactionId = await stripeService.pay(
        amount: amount,
        currency: currency,
      );
      return Right(transactionId);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in payWith method in CheckoutPaymentRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
