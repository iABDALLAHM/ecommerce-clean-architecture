import 'dart:convert';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/errors/custom_exception.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@LazySingleton()
class StripeService {
  StripeService({required Stripe stripe}) : _stripe = stripe;
  final Stripe _stripe;

  Future<void> init() async {
    Stripe.publishableKey = kPublishableKey;
    await _stripe.applySettings();
  }

  Future<String?> createPaymentIntent({
    required int amount,
    required String currency,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("https://api.stripe.com/v1/payment_intents"),
        headers: {
          "Authorization":
              "Bearer sk_test_51TYSTBFtj5mILhHkSk6mEgJoYekKNOluCu1YCXBEVie7kQcCXuCcfYQ7vXKYqZ7rqGFHX2JGw9ZIwWKpPWEftWhm00ZMvWjPVg", // TODO: انقلها لـ Backend (Supabase Edge Function)
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: {"amount": amount.toString(), "currency": currency},
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body)["client_secret"];
      } else {
        throw CustomException(
          exceptionMeassge: LocaleKeys.errors_payment_prepareIntentError.tr(
            namedArgs: {'statusCode': response.statusCode.toString()},
          ),
        );
      }
    } on CustomException {
      rethrow;
    } catch (e) {
      throw CustomException(
        exceptionMeassge: LocaleKeys.errors_payment_networkError.tr(),
      );
    }
  }

  Future<String> pay({required double amount, required String currency}) async {
    try {
      await init();
      final int amountInMinorUnits = (amount * 100).round();
      String? clientSecret = await createPaymentIntent(
        amount: amountInMinorUnits,
        currency: currency,
      );

      if (clientSecret == null || clientSecret.isEmpty) {
        throw CustomException(
          exceptionMeassge: LocaleKeys.errors_payment_createIntentError.tr(),
        );
      }

      await _stripe.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: "FruitsHub",
          style: ThemeMode.system,
        ),
      );

      await _stripe.presentPaymentSheet();

      final paymentIntent = await _stripe.retrievePaymentIntent(clientSecret);

      if (paymentIntent.status != PaymentIntentsStatus.Succeeded) {
        throw CustomException(
          exceptionMeassge: LocaleKeys.errors_payment_incompleteError.tr(),
        );
      }

      return paymentIntent.id;
    } on StripeException catch (e) {
      switch (e.error.code) {
        case FailureCode.Canceled:
          throw CustomException(
            exceptionMeassge: LocaleKeys.errors_payment_canceledError.tr(),
          );
        case FailureCode.Timeout:
          throw CustomException(
            exceptionMeassge: LocaleKeys.errors_payment_timeoutError.tr(),
          );
        case FailureCode.Failed:
        case FailureCode.Unknown:
          throw CustomException(
            exceptionMeassge: LocaleKeys.errors_payment_failedError.tr(),
          );
      }
    } on CustomException {
      rethrow;
    } catch (e) {
      throw CustomException(
        exceptionMeassge: LocaleKeys.errors_payment_unexpectedError.tr(),
      );
    }
  }
}
