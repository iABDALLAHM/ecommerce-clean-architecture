import 'package:ecommerce_clean_architecture/core/models/query_params.dart';

abstract class DatabaseService {
  Future<List> getPaginatedData({
    required String path,
    required String orderByField,
    int limit = 4,
    String? lastDocument,
  });

  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
  });

  Future<void> addSingleData({
    required String path,
    required String documentId,
    required Map<String, dynamic> data,
  });

  Future<void> addNestedData({
    required String path,
    required String subCollection,
    required String documentId,
    required Map<String, dynamic> data,
  });

  Future<void> addSubCollectionData({
    required String path,
    required String subCollection,
    required String documentId,
    required Map<String, dynamic> data,
  });

  Future<void> removeNestedData({
    required String path,
    required String subCollection,
    required String documentId,
    required Map<String, dynamic> data,
  });

  Future<dynamic> getSingleData({
    required String path,
    required String documentId,
  });

  Future<dynamic> getQueryData({
    required String path,
    required QueryParams query,
  });

  Future<dynamic> getNestedData({
    required String path,
    required String documentId,
    required String subCollection,
  });

  Future<dynamic> getData({required String path});

  Future<void> updateDate({
    required Map<String, dynamic> data,
    required String path,
    required String documentId,
  });

  Stream<dynamic> getQueryStreamData({
    required String path,
    required QueryParams query,
  });

  Future<bool> checkIfDataExists({
    required String path,
    required String documentId,
  });
}
