import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/features/auth/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImplementation implements AuthRepository {
  final AuthService authService;

  AuthRepositoryImplementation({required this.authService});

  @override
  Future<Either<Failure, String>> createNewAccount({
    required String email,
    required String password,
  }) async {
    try {
      final user =
          await authService.register(email: email, password: password) as User;

      return Right(user.uid);
    } on CustomException catch (e) {
      log(
        "error happend in AuthRepoImplementation in createNewAccount the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in createNewAccount in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, String>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      var user = await authService.signIn(email: email, password: password);
      return Right(user.uid);
    } on CustomException catch (e) {
      log("error happend in AuthRepoImplementation in signIn the error : $e");
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in signIn in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await authService.signOut();
      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in AuthRepoImplementation in signOut the error : ${e.exceptionMeassge}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in signOut in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> updatePassword({
    required String newPassword,
    required String oldPassword,
  }) async {
    try {
      await authService.updatePassword(
        newPassword: newPassword,
        oldPassword: oldPassword,
      );
      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in AuthRepoImplementation in updatePassword the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in updatePassword in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> deleteCurrentUser() async {
    try {
      await authService.delete();
      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in AuthRepoImplementation in deleteCurrentUser the error : $e",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in deleteCurrentUser in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, String?>> getCurrentUserId() async {
    try {
      var result = await authService.getCurrentUserId();
      return Right(result);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getCurrentUserId in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> sendResetPasswordEmail({
    required String email,
  }) async {
    try {
      await authService.resetPassword(email: email);
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in sendResetPasswordEmail in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> updateEmail({
    required String password,
    required String email,
  }) async {
    try {
      await authService.updateEmail(email: email, password: password);
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in updateEmail in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> confirmationPassword({
    required String newPassword,
    required String code,
  }) async {
    try {
      await authService.confirmPasswordReset(
        code: code,
        newPassword: newPassword,
      );
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in confirmationPassword in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      var userCredential = await authService.signInWithGoogle();

      UserEntity userEntity = UserModel(
        name: userCredential.user?.displayName ?? "",
        email: userCredential.user?.email ?? "",
        uId: userCredential.user?.uid ?? "",
        userImage: userCredential.user?.photoURL ?? kDefaultUserImageUrl,
      ).toEntity();

      return Right(userEntity);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in signInWithGoogle in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook() async {
    try {
      var userCredential = await authService.signInWithFacebook();

      UserEntity userEntity = UserModel(
        name: userCredential.user?.displayName ?? "",
        email: userCredential.user?.email ?? "",
        uId: userCredential.user?.uid ?? "",
        userImage: userCredential.user?.photoURL ?? kDefaultUserImageUrl,
      ).toEntity();

      return Right(userEntity);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in signInWithFacebook in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> confirmChangeEmail({
    required String code,
  }) async {
    try {
      await authService.confirmChangeEmail(code: code);
      return Right(null);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in confirmChangeEmail in method in AuthRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
