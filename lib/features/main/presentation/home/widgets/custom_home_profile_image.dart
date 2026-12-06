import 'package:ecommerce_clean_architecture/core/cubits/get_user_data_cubit/get_user_data_cubit.dart';
import 'package:ecommerce_clean_architecture/core/cubits/get_user_data_cubit/get_user_data_state.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomHomeProfileImage extends StatefulWidget {
  const CustomHomeProfileImage({super.key});

  @override
  State<CustomHomeProfileImage> createState() => _CustomHomeProfileImageState();
}

class _CustomHomeProfileImageState extends State<CustomHomeProfileImage> {
  @override
  void initState() {
    context.read<GetUserDataCubit>().getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: context.colors.primaryLight,
      ),
      child: BlocBuilder<GetUserDataCubit, GetUserDataState>(
        builder: (context, state) {
          if (state is SuccessGetUserDataState) {
            return ClipOval(
              child: Image.network(
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                state.userEntity.userImage,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.person);
                },
              ),
            );
          }
          return SizedBox(width: 40, height: 40, child: Icon(Icons.person));
        },
      ),
    );
  }
}
