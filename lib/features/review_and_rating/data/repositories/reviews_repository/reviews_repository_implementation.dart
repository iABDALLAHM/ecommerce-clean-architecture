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
import 'package:ecommerce_clean_architecture/features/auth/auth.dart';
import 'package:ecommerce_clean_architecture/features/review_and_rating/data/models/review_model/product_review_model.dart';
import 'package:ecommerce_clean_architecture/features/review_and_rating/domain/entities/entities/product_review_with_user/product_review_with_user_entity.dart';
import 'package:ecommerce_clean_architecture/features/review_and_rating/domain/entities/repositories/reviews_repository/reviews_repository.dart';
import 'package:ecommerce_clean_architecture/features/review_and_rating/domain/entities/entities/product_review_entity/product_review_entity.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ReviewsRepository)
class ReviewsRepositoryImplementation implements ReviewsRepository {
  final DatabaseService _databaseService;

  ReviewsRepositoryImplementation({required DatabaseService databaseService})
    : _databaseService = databaseService;

  @override
  Future<Either<Failure, void>> addReview({
    required ProductReviewEntity productReviewEntity,
  }) async {
    try {
      await _databaseService.addData(
        path: BackendEndPoints.reviewsCollection,
        data: ProductReviewModel.fromEntity(
          productReviewEntity: productReviewEntity,
        ).toMap(),
      );
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in addReview method in ReviewsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductReviewWithUserEntity>>>
  getAllReviewsForSpecificProduct({required String productCode}) async {
    try {
      var result = await _databaseService.getQueryData(
        path: BackendEndPoints.reviewsCollection,
        query: QueryParams(
          conditions: [
            QueryCondition(field: "productCode", isEqualTo: productCode),
          ],
        ),
      );

      List<ProductReviewWithUserEntity> productsWithUsersList = [];

      for (var productReview in result) {
        ProductReviewEntity productReviewEntity = ProductReviewModel.fromJson(
          productReview,
        ).toEntity();

        var userModel = await _databaseService.getSingleData(
          path: BackendEndPoints.usersCollection,
          documentId: productReviewEntity.reviewerUid,
        );

        UserEntity user = UserModel.fromJson(userModel).toEntity();

        productsWithUsersList.add(
          ProductReviewWithUserEntity(
            productReviewEntity: productReviewEntity,
            userEntity: user,
          ),
        );
      }

      return Right(productsWithUsersList);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getAllReviewsForSpecificProduct method in ReviewsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
