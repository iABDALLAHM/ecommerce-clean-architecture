import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/features/main/domain/repositories/images_repository/images_repository.dart';
import 'package:ecommerce_clean_architecture/core/services/storage_service/storage_service.dart';
import 'package:ecommerce_clean_architecture/core/utils/backend_end_points.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ImagesRepository)
class ImagesRepositoryImplementation implements ImagesRepository {
  final StorageService storageService;
  ImagesRepositoryImplementation({required this.storageService});
  @override
  Future<Either<Failure, String>> uploadImage({required File file}) async {
    try {
      String imageUrl = await storageService.uploadFile(
        file: file,
        path: BackendEndPoints.featuredProductsCollection,
      );
      return Right(imageUrl);
    } on CustomException catch (e) {
      log("error happend in ImagesRepoImplementation in uploadImage $e");
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in uploadImage method in ImagesRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
