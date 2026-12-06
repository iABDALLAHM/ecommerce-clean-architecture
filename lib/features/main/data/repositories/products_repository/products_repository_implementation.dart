import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:ecommerce_clean_architecture/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_clean_architecture/features/main/domain/entities/product_entity/product_entity.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/core/errors/failure.dart';
import 'package:ecommerce_clean_architecture/core/errors/server_failure.dart';
import 'package:ecommerce_clean_architecture/features/main/data/models/product_model/product_model.dart';
import 'package:ecommerce_clean_architecture/core/models/query_params.dart';
import 'package:ecommerce_clean_architecture/features/main/domain/repositories/products_repository/products_repository.dart';
import 'package:ecommerce_clean_architecture/core/services/database_service/database_service.dart';
import 'package:ecommerce_clean_architecture/core/utils/backend_end_points.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductsRepository)
class ProductsRepositoryImplementation implements ProductsRepository {
  final DatabaseService databaseService;
  final SecureStorageRepository _secureStorageRepository;

  ProductsRepositoryImplementation({
    required this.databaseService,
    required SecureStorageRepository secureStorageRepository,
  }) : _secureStorageRepository = secureStorageRepository;

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required String? lastProduct,
  }) async {
    try {
      var data = await databaseService.getPaginatedData(
        path: BackendEndPoints.productsCollection,
        lastDocument: lastProduct,
        orderByField: "productCode",
      );

      List<ProductEntity> productsList = [];
      for (var productEntity in data) {
        productsList.add(ProductModel.fromJson(productEntity).toEntity());
      }

      return Right(productsList);
    } on CustomException catch (e) {
      log(
        "this error happend in ProductsRepoImplementation in getProducts method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> addFavoriteProduct({
    required ProductEntity product,
  }) async {
    try {
      var result = await _secureStorageRepository.getData(key: keyUserId);

      if (result == null) {
        return Left(ServerFailure(message: "فشل في إيجاد بيانات المستخدم"));
      } else {
        await databaseService.addNestedData(
          path: BackendEndPoints.usersCollection,
          subCollection: BackendEndPoints.favoriteProductsCollection,
          data: ProductModel.fromEntity(productEntity: product).toMap(),
          documentId: result,
        );
        return Right(null);
      }
    } on CustomException catch (e) {
      log(
        "this error happend in ProductsRepoImplementation in addFavoriteProducts method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in addFavoriteProduct method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getFavoriteProducts() async {
    try {
      var userId = await _secureStorageRepository.getData(key: keyUserId);

      if (userId == null) {
        return Left(ServerFailure(message: "فشل في إيجاد بيانات المستخدم"));
      } else {
        var result = await databaseService.getNestedData(
          path: BackendEndPoints.usersCollection,
          subCollection: BackendEndPoints.favoriteProductsCollection,
          documentId: userId,
        );
        List<ProductEntity> favProducts = (result as List)
            .map((ele) => ProductModel.fromJson(ele).toEntity())
            .toList();
        return Right(favProducts);
      }
    } on CustomException catch (e) {
      log(
        "this error happend in ProductsRepoImplementation in getFavoriteProducts method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getFavoriteProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts({
    required String searchName,
    required String languageCode,
  }) async {
    try {
      var data = await databaseService.getQueryData(
        path: BackendEndPoints.productsCollection,
        query: QueryParams(
          conditions: [
            QueryCondition(
              field: "productName.productName_$languageCode",
              isGreaterThanOrEqualTo: searchName,
              isLessThanOrEqualTo: '$searchName\uf8ff',
            ),
          ],
        ),
      );

      List<ProductEntity> productsList = [];
      for (var productModel in data) {
        productsList.add(ProductModel.fromJson(productModel).toEntity());
      }

      return Right(productsList);
    } on CustomException catch (e) {
      log(
        "this error happend in ProductsRepoImplementation in searchProducts method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in searchProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, void>> removeFavoriteProduct({
    required ProductEntity product,
  }) async {
    try {
      var userId = await _secureStorageRepository.getData(key: keyUserId);
      if (userId == null) {
        return Left(ServerFailure(message: "فشل في إيجاد بيانات المستخدم"));
      } else {
        await databaseService.removeNestedData(
          path: BackendEndPoints.usersCollection,
          subCollection: BackendEndPoints.favoriteProductsCollection,
          data: ProductModel.fromEntity(productEntity: product).toMap(),
          documentId: userId,
        );
        return Right(null);
      }
    } on CustomException catch (e) {
      log(
        "this error happend in ProductsRepoImplementation in removeFavoriteProduct method ${e.toString()}",
      );
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in removeFavoriteProduct method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getHighPriceProducts() async {
    try {
      var result = await databaseService.getQueryData(
        path: BackendEndPoints.productsCollection,
        query: QueryParams(
          order: QueryOrder(field: "productPrice", descending: true),
        ),
      );
      List<ProductEntity> highProductsPrice = [];
      for (var product in result) {
        highProductsPrice.add(ProductModel.fromJson(product).toEntity());
      }
      return Right(highProductsPrice);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getHighPriceProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getLowPriceProducts() async {
    try {
      var result = await databaseService.getQueryData(
        path: BackendEndPoints.productsCollection,
        query: QueryParams(order: QueryOrder(field: "productPrice")),
      );
      List<ProductEntity> lowProductsPrice = [];
      for (var product in result) {
        lowProductsPrice.add(ProductModel.fromJson(product).toEntity());
      }
      return Right(lowProductsPrice);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getLowPriceProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getSortedProductsByName({
    required String languageCode,
  }) async {
    try {
      var result = await databaseService.getQueryData(
        path: BackendEndPoints.productsCollection,
        query: QueryParams(
          order: QueryOrder(field: "productName.productName_$languageCode"),
        ),
      );
      List<ProductEntity> sortedByNameProducts = [];
      for (var product in result) {
        sortedByNameProducts.add(ProductModel.fromJson(product).toEntity());
      }
      return Right(sortedByNameProducts);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getSortedProductsByName method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getFilterdProducts({
    required List<QueryCondition> conditions,
  }) async {
    try {
      var result = await databaseService.getQueryData(
        path: BackendEndPoints.productsCollection,
        query: QueryParams(conditions: conditions),
      );

      List<ProductEntity> sortedByNameProducts = [];
      for (var product in result) {
        sortedByNameProducts.add(ProductModel.fromJson(product).toEntity());
      }

      return Right(sortedByNameProducts);
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.exceptionMeassge));
    } catch (e, stackTrace) {
      log(
        "Unexpected error in getFilterdProducts method in ProductsRepositoryImplementation",
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServerFailure(message: LocaleKeys.errors_unexpectedError.tr()),
      );
    }
  }
}
