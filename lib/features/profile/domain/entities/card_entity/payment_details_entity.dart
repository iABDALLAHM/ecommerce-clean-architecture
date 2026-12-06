enum PaymentProvider { stripe, none }

enum PaymentStatus { pending, paid }

class PaymentDetailsEntity {
  PaymentProvider? provider;
  String? method;
  PaymentStatus? status;
  String? transactionId;
  String? currency;
  DateTime? paidAt;

  PaymentDetailsEntity({
    this.provider,
    this.method,
    this.status,
    this.transactionId,
    this.currency,
    this.paidAt,
  });
}
