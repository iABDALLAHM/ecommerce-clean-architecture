import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/functions/show_snack_bar.dart';
import 'package:ecommerce_clean_architecture/core/widgets/custom_button.dart';
import 'package:ecommerce_clean_architecture/features/checkout/checkout.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/address_section/cubits/address_validation_cubit/address_validation_cubit.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_cubit.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/address_cubit/address_cubit.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/checkout_payment_cubit/checkout_payment_cubit.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/checkout_payment_cubit/checkout_payment_state.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/function/change_button_text.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/widgets/check_out_steps.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/widgets/check_out_page_view.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/widgets/select_address_bottom_sheet.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../profile/domain/entities/card_entity/payment_details_entity.dart';

class CheckOutViewBody extends StatefulWidget {
  const CheckOutViewBody({
    super.key,
    required this.onChange,
    required this.isOldOrder,
  });

  final ValueChanged<int> onChange;
  final bool isOldOrder;

  @override
  State<CheckOutViewBody> createState() => _CheckOutViewBodyState();
}

class _CheckOutViewBodyState extends State<CheckOutViewBody> {
  late PageController pageController;
  late int currentPage;

  @override
  void initState() {
    currentPage = widget.isOldOrder == true ? 2 : 0;
    pageController = PageController(initialPage: currentPage);
    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page!.round();
      });
      widget.onChange(currentPage);
    });
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),

        CheckOutSteps(
          currentPage: currentPage,
          tappedStep: (index) {
            if (index < currentPage) {
              pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          },
        ),

        Expanded(child: CheckOutPageView(pageController: pageController)),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: BlocListener<CheckoutPaymentCubit, CheckoutPaymentState>(
              listener: (context, state) {
                if (state is SuccessCheckoutPaymentState) {
                  _completePaymentDetails(transactionId: state.transactionId);
                  _triggerAddOrderCubit(context);
                } else if (state is FailureCheckoutPaymentState) {
                  showSnackBar(context, message: state.errorMessage);
                }
              },
              child: CustomButton(
                text: changeButtonText(
                  context: context,
                  currentPage: currentPage,
                ),
                onPressed: () {
                  var provider = context
                      .read<CheckOutCubit>()
                      .orderEntity
                      .paymentDetailsEntity
                      .provider;

                  if (currentPage == 0) {
                    _handleShippingSectionOptions(context: context);
                  } else if (currentPage == 1) {
                    _handleAddressSection(context);
                  } else if (currentPage == 2) {
                    _handlePaymentOptionsSection(context);
                  } else if (currentPage == 3) {
                    if (provider == PaymentProvider.none) {
                      _triggerAddOrderCubit(context);
                    } else {
                      _triggerCheckOutPayment(context);
                    }
                  }
                },
              ),
            ),
          ),
        ),

        const SizedBox(height: 100),
      ],
    );
  }

  void _triggerCheckOutPayment(BuildContext context) {
    var provider = context
        .read<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;
    var amount = context.read<CheckOutCubit>().orderEntity.totalPrice;
    if (provider != null) {
      context.read<CheckoutPaymentCubit>().pay(
        paymentProvider: provider,
        amount: amount,
      );
    }
  }

  void _handleShippingSectionOptions({required BuildContext context}) {
    var provider = context
        .read<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;
    var addressCubit = context.read<AddressCubit>();
    var checkOutCubit = context.read<CheckOutCubit>();
    var address = context
        .read<CheckOutCubit>()
        .orderEntity
        .shippingAddressEntity;

    if (provider != null) {
      if (address.address != null) {
        pageController.nextPage(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      } else {
        context.read<AddressCubit>().getAddressForCurrentUser(
          userId: context.read<CheckOutCubit>().orderEntity.uId,
        );
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return MultiBlocProvider(
              providers: [
                BlocProvider.value(value: addressCubit),
                BlocProvider.value(value: checkOutCubit),
              ],
              child: SelectAddressBottomSheet(controller: pageController),
            );
          },
        );
      }
    } else {
      showSnackBar(
        context,
        message: LocaleKeys.checkout_messages_pleaseSpecifyPaymentMethod.tr(
          context: context,
        ),
      );
    }
  }

  void _handleAddressSection(BuildContext context) {
    var provider = context
        .read<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;
    var addressValidationCubit = context
        .read<AddressValidationCubit>()
        .vaildate();
    ShippingAddressEntity addressEntity = context
        .read<CheckOutCubit>()
        .orderEntity
        .shippingAddressEntity;
    if (addressValidationCubit) {
      if (provider == PaymentProvider.none) {
        pageController.animateToPage(
          3,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      } else {
        pageController.animateToPage(
          2,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
      if (addressEntity.saveLocation) {
        context.read<AddressCubit>().saveAddress(addressEntity: addressEntity);
      }
    }
  }

  void _handlePaymentOptionsSection(BuildContext context) {
    var provider = context
        .read<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;

    if (provider == null) {
      showSnackBar(
        context,
        message: LocaleKeys.common_choosePaymentMethod.tr(context: context),
      );
    } else {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _triggerAddOrderCubit(BuildContext context) {
    var orderEntity = context.read<CheckOutCubit>().orderEntity;
    if (orderEntity.uId.isEmpty ||
        orderEntity.shippingAddressEntity.name == null ||
        orderEntity.paymentDetailsEntity.provider == null) {
      showSnackBar(
        context,
        message: LocaleKeys.checkout_messages_completeTheInformation.tr(
          context: context,
        ),
      );
    } else {
      context.read<AddOrderCubit>().addOrder(orderEntity: orderEntity);
    }
  }

  void _completePaymentDetails({required String transactionId}) {
    context.read<CheckOutCubit>().completePaymentDetails(
      transactionId: transactionId,
    );
  }

  // void _handlePaymentSection(BuildContext context) {
  //   var paymentValidationCubit = context
  //       .read<PaymentValidationCubit>()
  //       .validate();

  //   CardEntity cardEntity = context
  //       .read<CheckOutCubit>()
  //       .orderEntity
  //       .cardEntity;

  //   if (paymentValidationCubit) {
  //     pageController.nextPage(
  //       duration: Duration(milliseconds: 300),
  //       curve: Curves.easeIn,
  //     );
  //   }
  //   if (cardEntity.markAsDefault) {
  //     context.read<PaymentDetailsCubit>().savePaymentDetails(
  //       cardEntity: cardEntity,
  //     );
  //   }
  // }
}
