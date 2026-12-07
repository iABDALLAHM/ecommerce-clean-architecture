import 'package:ecommerce_clean_architecture/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_clean_architecture/core/services/notification_service/push_notification_service.dart';
import 'package:ecommerce_clean_architecture/features/cart/domain/entities/cart_entity/cart_entity.dart';
import 'package:ecommerce_clean_architecture/features/cart/domain/entities/cart_item_entity/cart_item_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_entity/order_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/order_status_entity/order_status_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/shipping_address_entity/shipping_address_entity.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_states.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/function/generate_order_number.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckOutCubit extends Cubit<CheckOutStates> {
  CheckOutCubit({
    required SecureStorageRepository secureStorageRepository,
    required this.pushNotificationService,
  }) : super(InitialCheckOutState());

  late OrderEntity orderEntity;
  late CartEntity cartEntity;

  final PushNotificationService pushNotificationService;

  void initializeOrder({
    CartEntity? cartEntity,
    OrderEntity? existingOrder,
    required String uId,
  }) {
    if (existingOrder != null) {
      this.cartEntity = CartEntity(
        items: existingOrder.cartEntity.items
            .map(
              (item) => CartItemEntity(
                productEntity: item.productEntity,
                quantity: item.quantity,
              ),
            )
            .toList(),
      );

      final shippingAddressEntity = ShippingAddressEntity(
        userId: existingOrder.shippingAddressEntity.userId,
        email: existingOrder.shippingAddressEntity.email,
        phone: existingOrder.shippingAddressEntity.phone,
        name: existingOrder.shippingAddressEntity.name,
        address: existingOrder.shippingAddressEntity.address,
        addressDetails: existingOrder.shippingAddressEntity.addressDetails,
        city: existingOrder.shippingAddressEntity.city,
      );

      orderEntity = OrderEntity(
        uId: existingOrder.uId,
        cartEntity: this.cartEntity,
        shippingAddressEntity: shippingAddressEntity,
        date: DateTime.now(),
        orderNumber: generateOrderNumber(),
        orderStatusEntity: OrderStatusEntity(),
        totalPrice: this.cartEntity.calculateTotalPrice(),
        paymentDetailsEntity: PaymentDetailsEntity(),
        fcmToken: existingOrder.fcmToken ?? "",
      );
    } else {
      this.cartEntity = CartEntity(
        items: cartEntity!.items
            .map(
              (item) => CartItemEntity(
                productEntity: item.productEntity,
                quantity: item.quantity,
              ),
            )
            .toList(),
      );

      orderEntity = OrderEntity(
        uId: uId,
        cartEntity: this.cartEntity,
        shippingAddressEntity: ShippingAddressEntity(userId: uId),
        date: DateTime.now(),
        orderNumber: generateOrderNumber(),
        orderStatusEntity: OrderStatusEntity(),
        totalPrice: this.cartEntity.calculateTotalPrice(),
        paymentDetailsEntity: PaymentDetailsEntity(),
        fcmToken: "",
      );
    }

    emit(CheckOutLoadedState(orderEntity: orderEntity));
  }

  Future<void> updateShippingOptions({
    required PaymentProvider provider,
  }) async {
    final double subtotal = orderEntity.cartEntity.calculateTotalPrice();

    orderEntity.paymentDetailsEntity.provider = provider;
    orderEntity.paymentDetailsEntity.currency = "EGP";
    orderEntity.paymentDetailsEntity.status = PaymentStatus.pending;
    orderEntity.paymentDetailsEntity.transactionId = null;
    orderEntity.paymentDetailsEntity.paidAt = null;

    if (provider == PaymentProvider.stripe) {
      orderEntity.totalPrice = subtotal;
      orderEntity.paymentDetailsEntity.method = "card";
    } else if (provider == PaymentProvider.none) {
      orderEntity.totalPrice = subtotal + 40;
      orderEntity.paymentDetailsEntity.method = "cod";
    }

    String? token = await pushNotificationService.getDeviceToken();

    orderEntity.fcmToken = token;
    emit(CheckOutLoadedState(orderEntity: orderEntity));
  }

  void completePaymentDetails({required String transactionId}) {
    if (orderEntity.paymentDetailsEntity.provider == PaymentProvider.stripe) {
      orderEntity.paymentDetailsEntity.status = PaymentStatus.paid;
      orderEntity.paymentDetailsEntity.transactionId = transactionId;
      orderEntity.paymentDetailsEntity.paidAt = DateTime.now();
      emit(CheckOutLoadedState(orderEntity: orderEntity));
    }
  }

  void updateShippingAddress({required ShippingAddressEntity address}) {
    orderEntity.shippingAddressEntity = address;
    emit(CheckOutLoadedState(orderEntity: orderEntity));
  }
}
