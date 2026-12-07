import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_routes.dart';
import 'package:ecommerce_clean_architecture/features/main/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomNotificationIcon extends StatelessWidget {
  const CustomNotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go("${AppRoutes.home}${AppRoutes.notifications}");
      },
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(9),
            decoration: ShapeDecoration(
              color: context.colorScheme.primaryContainer,
              shape: OvalBorder(),
            ),
            child: Icon(
              Icons.notifications_outlined,
              color: context.colorScheme.onPrimaryContainer,
            ),
          ),
          BlocBuilder<GetNotificationsCubit, GetNotificationsStates>(
            builder: (context, state) {
              if (state is SuccessGetNotificationsState) {
                return Positioned(
                  top: 5,
                  right: 16,
                  child: Icon(
                    Icons.circle,
                    size: 10,
                    color: context.colorScheme.error,
                  ),
                );
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }
}
