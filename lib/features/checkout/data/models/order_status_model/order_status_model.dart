import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_status_entity/order_status_entity.dart';

class OrderStatusModel {
  final bool acceptOrder;
  final DateTime? acceptedAt;

  final bool orderShipped;
  final DateTime? shippedAt;

  final bool outOfDelivery;
  final DateTime? outOfDeliveryAt;

  final bool orderDelivered;
  final DateTime? deliverdAt;

  OrderStatusModel({
    required this.acceptOrder,
    required this.acceptedAt,
    required this.orderShipped,
    required this.shippedAt,
    required this.outOfDelivery,
    required this.outOfDeliveryAt,
    required this.orderDelivered,
    required this.deliverdAt,
  });

  factory OrderStatusModel.fromEntity({
    required OrderStatusEntity orderStatusEntity,
  }) {
    return OrderStatusModel(
      acceptOrder: orderStatusEntity.acceptOrder,
      orderShipped: orderStatusEntity.orderShipped,
      outOfDelivery: orderStatusEntity.outOfDelivery,
      orderDelivered: orderStatusEntity.orderDelivered,
      acceptedAt: orderStatusEntity.acceptedAt,
      shippedAt: orderStatusEntity.shippedAt,
      outOfDeliveryAt: orderStatusEntity.outOfDeliveryAt,
      deliverdAt: orderStatusEntity.deliverdAt,
    );
  }

  factory OrderStatusModel.fromJson(Map<String, dynamic> json) {
    return OrderStatusModel(
      acceptOrder: (json["acceptOrder"] as bool?) ?? false,
      orderShipped: (json["orderShipped"] as bool?) ?? false,
      outOfDelivery: (json["outOfDelivery"] as bool?) ?? false,
      orderDelivered: (json["orderDelivered"] as bool?) ?? false,
      acceptedAt: json["acceptedAt"] != null
          ? (json["acceptedAt"] as Timestamp).toDate()
          : null,
      shippedAt: json["shippedAt"] != null
          ? (json["shippedAt"] as Timestamp).toDate()
          : null,
      outOfDeliveryAt: json["outOfDeliveryAt"] != null
          ? (json["outOfDeliveryAt"] as Timestamp).toDate()
          : null,
      deliverdAt: json["deliverdAt"] != null
          ? (json["deliverdAt"] as Timestamp).toDate()
          : null,
    );
  }

  OrderStatusEntity toEntity() {
    return OrderStatusEntity(
      acceptOrder: acceptOrder,
      acceptedAt: acceptedAt,
      shippedAt: shippedAt,
      orderShipped: orderShipped,
      outOfDelivery: outOfDelivery,
      outOfDeliveryAt: outOfDeliveryAt,
      orderDelivered: orderDelivered,
      deliverdAt: deliverdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "acceptOrder": acceptOrder,
      "acceptedAt": acceptedAt,
      "orderShipped": orderShipped,
      "shippedAt": shippedAt,
      "outOfDelivery": outOfDelivery,
      "outOfDeliveryAt": outOfDeliveryAt,
      "orderDelivered": orderDelivered,
      "deliverdAt": deliverdAt,
    };
  }
}
