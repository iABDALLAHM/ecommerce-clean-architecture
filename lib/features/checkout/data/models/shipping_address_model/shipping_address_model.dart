import 'package:ecommerce_clean_architecture/features/checkout/domain/entities/shipping_address_entity/shipping_address_entity.dart';

class ShippingAddressModel {
  final String userId;
  String? name;
  String? email;
  String? phone;
  String? address;
  String? addressDetails;
  String? city;
  bool saveLocation;

  ShippingAddressModel({
    this.name,
    this.email,
    this.phone,
    this.address,
    this.addressDetails,
    this.city,
    required this.saveLocation,
    required this.userId,
  });

  factory ShippingAddressModel.fromEntity({
    required ShippingAddressEntity shippingAddressEntity,
  }) {
    return ShippingAddressModel(
      name: shippingAddressEntity.name,
      email: shippingAddressEntity.email,
      phone: shippingAddressEntity.phone,
      address: shippingAddressEntity.address,
      addressDetails: shippingAddressEntity.addressDetails,
      city: shippingAddressEntity.city,
      saveLocation: shippingAddressEntity.saveLocation,
      userId: shippingAddressEntity.userId,
    );
  }

  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) {
    return ShippingAddressModel(
      name: json["name"] ?? "",
      saveLocation: (json["saveLocation"] as bool?) ?? false,
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      address: json["address"] ?? "",
      addressDetails: json["addressDetails"] ?? "",
      city: json["city"] ?? "",
      userId: json["userId"] ?? "",
    );
  }

  ShippingAddressEntity toEntity() {
    return ShippingAddressEntity(
      name: name,
      saveLocation: saveLocation,
      email: email,
      phone: phone,
      address: address,
      addressDetails: addressDetails,
      city: city,
      userId: userId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "saveLocation": saveLocation,
      "userId": userId,
      "name": name,
      "email": email,
      "phone": phone,
      "address": address,
      "addressDetails": addressDetails,
      "city": city,
    };
  }
}
