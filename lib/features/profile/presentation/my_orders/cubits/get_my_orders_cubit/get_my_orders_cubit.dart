import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_clean_architecture/features/checkout/domain/repositories/order_repository/orders_repository.dart';
import 'package:ecommerce_clean_architecture/features/profile/presentation/my_orders/cubits/get_my_orders_cubit/get_my_orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMyOrdersCubit extends Cubit<GetMyOrdersState> {
  GetMyOrdersCubit({
    required this.ordersRepository,
    required SecureStorageRepository secureStorageRepository,
  }) : _secureStorageRepository = secureStorageRepository,
       super(LoadingGetMyOrdersState());

  final SecureStorageRepository _secureStorageRepository;
  final OrdersRepository ordersRepository;

  Future<void> getOrders() async {
    emit(LoadingGetMyOrdersState());
    var userId = await _secureStorageRepository.getData(key: keyUserId);
    if (userId == null) {
      emit(
        FailureGetMyOrdersState(errorMessage: "فشل  في إيجاد بيانات المستخدم"),
      );
    } else {
      var result = await ordersRepository.getOrders(userId: userId);
      result.fold(
        (failure) {
          emit(FailureGetMyOrdersState(errorMessage: failure.message));
        },
        (orders) {
          emit(SuccessGetMyOrdersState(myOrders: orders));
        },
      );
    }
  }
}
