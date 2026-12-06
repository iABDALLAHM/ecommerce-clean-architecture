import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/core/services/database_service/database_service.dart';
import 'package:ecommerce_clean_architecture/core/utils/backend_end_points.dart';
import 'package:ecommerce_clean_architecture/features/auth/auth.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImplementation implements UserRepository {
  final DatabaseService databaseService;

  UserRepositoryImplementation({required this.databaseService});

  @override
  Future<Either<Failure, void>> addUserData({
    required UserEntity userEntity,
  }) async {
    try {
      await databaseService.addSingleData(
        path: BackendEndPoints.usersCollection,
        data: UserModel.fromEntity(userEntity).toMap(),
        documentId: userEntity.uId,
      );
      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in UserRepoImplementation in addUserData the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in addUserData method in UserRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserData({required String uId}) async {
    try {
      var userMap = await databaseService.getSingleData(
        path: BackendEndPoints.usersCollection,
        documentId: uId,
      );

      UserEntity user = UserModel.fromJson(userMap).toEntity();
      return Right(user);
    } on CustomException catch (e) {
      log(
        "error happend in UserRepoImplementation in getUserData the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getUserData method in UserRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> updateUserData({
    required UserEntity userEntity,
  }) async {
    try {
      await databaseService.updateDate(
        data: UserModel.fromEntity(userEntity).toMap(),
        path: BackendEndPoints.usersCollection,
        documentId: userEntity.uId,
      );

      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in UserRepoImplementation in updateUserData the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in updateUserData method in UserRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<bool> checkIfUserExists({required String uId}) async {
    try {
      return await databaseService.checkIfDataExists(
        path: BackendEndPoints.usersCollection,
        documentId: uId,
      );
    } on CustomException catch (e) {
      log(
        "error happend in UserRepoImplementation in checkIfUserExists the error : $e",
      );
      return false;
    }
  }
}
