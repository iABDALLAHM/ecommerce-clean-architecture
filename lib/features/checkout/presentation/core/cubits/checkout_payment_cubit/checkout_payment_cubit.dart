import 'package:ecommerce_clean_architecture/features/checkout/domain/repositories/checkout_payment_repository/checkout_payment_repository.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/checkout_payment_cubit/checkout_payment_state.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckoutPaymentCubit extends Cubit<CheckoutPaymentState> {
  CheckoutPaymentCubit({
    required CheckoutPaymentRepository checkoutPaymentRepository,
  }) : _checkoutPaymentRepository = checkoutPaymentRepository,
       super(InitialCheckoutPaymentState());

  final CheckoutPaymentRepository _checkoutPaymentRepository;
  Future<void> pay({
    required PaymentProvider paymentProvider,
    required double amount,
  }) async {
    emit(LoadingCheckoutPaymentState());

    var result = await _checkoutPaymentRepository.payWith(
      amount: amount,
      paymentProvider: paymentProvider,
      currency: "egp",
    );

    result.fold(
      (faliure) {
        emit(FailureCheckoutPaymentState(errorMessage: faliure.message));
      },
      (transactionId) {
        emit(SuccessCheckoutPaymentState(transactionId: transactionId));
      },
    );
  }
}
