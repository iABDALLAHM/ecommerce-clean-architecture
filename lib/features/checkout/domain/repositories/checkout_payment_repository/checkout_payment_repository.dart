import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';

abstract class CheckoutPaymentRepository {
  Future<Either<Failure, String>> payWith({
    required double amount,
    required PaymentProvider paymentProvider,
    required String currency,
  });
}
