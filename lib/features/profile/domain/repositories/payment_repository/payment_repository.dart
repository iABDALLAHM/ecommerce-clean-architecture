import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';

abstract class PaymentRepository {
  Future<Either<Failure, void>> addNewCard({required dynamic card});
  Future<Either<Failure, List<dynamic>>> getMyCards({required String uId});
}
