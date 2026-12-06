import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';

class PaymentDetailsModel {
  final PaymentProvider? provider;
  final String? method;
  final PaymentStatus? status;
  final String? transactionId;
  final String? currency;
  final DateTime? paidAt;

  const PaymentDetailsModel({
    this.provider,
    this.method,
    this.status,
    this.transactionId,
    this.currency,
    this.paidAt,
  });

  factory PaymentDetailsModel.fromEntity({
    required PaymentDetailsEntity paymentDetailsEntity,
  }) {
    return PaymentDetailsModel(
      provider: paymentDetailsEntity.provider,
      method: paymentDetailsEntity.method,
      status: paymentDetailsEntity.status,
      currency: paymentDetailsEntity.currency,
      paidAt: paymentDetailsEntity.paidAt,
      transactionId: paymentDetailsEntity.transactionId,
    );
  }

  factory PaymentDetailsModel.fromJson(Map<String, dynamic> json) {
    return PaymentDetailsModel(
      provider: PaymentProvider.values.asNameMap()[json["provider"]],
      method: json["method"],
      status: PaymentStatus.values.asNameMap()[json["status"]],
      currency: json["currency"] ?? "",
      paidAt: json["paidAt"] is Timestamp
          ? (json["paidAt"] as Timestamp).toDate()
          : null,
      transactionId: json["transactionId"] ?? "",
    );
  }

  PaymentDetailsEntity toEntity() {
    return PaymentDetailsEntity(
      provider: provider,
      method: method,
      status: status,
      currency: currency,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "provider": provider?.name,
      "method": method,
      "status": status?.name,
      "transactionId": transactionId,
      "currency": currency,
      "paidAt": paidAt,
    };
  }
}
