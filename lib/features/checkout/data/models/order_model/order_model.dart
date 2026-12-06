import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_clean_architecture/features/cart/data/models/cart_model/cart_model.dart';
import 'package:ecommerce_clean_architecture/features/checkout/data/models/order_status_model/order_status_model.dart';
import 'package:ecommerce_clean_architecture/features/checkout/data/models/shipping_address_model/shipping_address_model.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_entity/order_entity.dart';
import 'package:ecommerce_clean_architecture/features/profile/data/models/card_model/payment_details_model.dart';

class OrderModel {
  final double totalPrice;
  final String uId;
  final CartModel cartModel;
  final ShippingAddressModel shippingAddressModel;
  final DateTime date;
  final String orderNumber;
  final OrderStatusModel orderStatusModel;
  final PaymentDetailsModel paymentDetailsModel;
  final String fcmToken;

  OrderModel({
    required this.totalPrice,
    required this.uId,
    required this.shippingAddressModel,
    required this.date,
    required this.orderNumber,
    required this.orderStatusModel,
    required this.paymentDetailsModel,
    required this.cartModel,
    required this.fcmToken,
  });

  factory OrderModel.fromEntity({required OrderEntity orderEntity}) {
    return OrderModel(
      paymentDetailsModel: PaymentDetailsModel.fromEntity(
        paymentDetailsEntity: orderEntity.paymentDetailsEntity,
      ),
      totalPrice: orderEntity.cartEntity.calculateTotalPrice(),
      uId: orderEntity.uId,
      shippingAddressModel: ShippingAddressModel.fromEntity(
        shippingAddressEntity: orderEntity.shippingAddressEntity,
      ),
      date: orderEntity.date,
      orderNumber: orderEntity.orderNumber,
      orderStatusModel: OrderStatusModel.fromEntity(
        orderStatusEntity: orderEntity.orderStatusEntity,
      ),
      cartModel: CartModel.fromEntity(cartEntity: orderEntity.cartEntity),
      fcmToken: orderEntity.fcmToken ?? "",
    );
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      paymentDetailsModel: PaymentDetailsModel.fromJson(
        (json["paymentDetailsModel"] as Map<String, dynamic>),
      ),
      totalPrice: (json["totalPrice"] as num?)?.toDouble() ?? 0.0,
      uId: (json["uId"]) ?? "",
      shippingAddressModel: ShippingAddressModel.fromJson(
        (json["shippingAddressModel"] as Map<String, dynamic>),
      ),
      date: (json["date"] as Timestamp).toDate(),
      orderNumber: json["orderNumber"] ?? "",
      orderStatusModel: OrderStatusModel.fromJson(json["orderStatusModel"]),
      cartModel: CartModel.fromJson(json["cartModel"]),
      fcmToken: json["fcmToken"] ?? "",
    );
  }

  OrderEntity toEntity() {
    return OrderEntity(
      cartEntity: cartModel.toEntity(),
      shippingAddressEntity: shippingAddressModel.toEntity(),
      uId: uId,
      date: date,
      orderNumber: orderNumber,
      orderStatusEntity: orderStatusModel.toEntity(),
      totalPrice: totalPrice,
      paymentDetailsEntity: paymentDetailsModel.toEntity(),
      fcmToken: fcmToken,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "cartModel": cartModel.toMap(),
      "paymentDetailsModel": paymentDetailsModel.toMap(),
      "orderNumber": orderNumber,
      "date": date,
      "orderStatusModel": orderStatusModel.toMap(),
      "totalPrice": totalPrice,
      "uId": uId,
      "shippingAddressModel": shippingAddressModel.toMap(),
      "fcmToken": fcmToken,
    };
  }
}
