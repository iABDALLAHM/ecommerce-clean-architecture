import 'package:ecommerce_clean_architecture/features/cart/domain/entities/cart_entity/cart_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_status_entity/order_status_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/shipping_address_entity/shipping_address_entity.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';

class OrderEntity {
  double totalPrice;
  final String uId;
  final CartEntity cartEntity;
  ShippingAddressEntity shippingAddressEntity;
  final DateTime date;
  final String orderNumber;
  final OrderStatusEntity orderStatusEntity;
  PaymentDetailsEntity paymentDetailsEntity;
  String? fcmToken;

  OrderEntity({
    required this.cartEntity,
    required this.shippingAddressEntity,
    required this.uId,
    required this.date,
    required this.orderNumber,
    required this.orderStatusEntity,
    required this.totalPrice,
    required this.paymentDetailsEntity,
    required this.fcmToken,
  });

  @override
  String toString() {
    return "$uId ";
  }
}
