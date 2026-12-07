import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/search/cubits/save_recent_search_cubit/save_recent_search_suggestions_cubit.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/search/cubits/save_recent_search_cubit/save_recent_search_suggestions_state.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/search/widgets/recent_search_suggest_widget.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecentSearchWidget extends StatefulWidget {
  const RecentSearchWidget({super.key, required this.searchController});
  final TextEditingController searchController;
  @override
  State<RecentSearchWidget> createState() => _RecentSearchWidgetState();
}

class _RecentSearchWidgetState extends State<RecentSearchWidget> {
  @override
  void initState() {
    context.read<SaveRecentSearchSuggestionsCubit>().getSugestions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.search_recentSearchResult.tr(context: context),
                style: AppStyles.textStyle13SemiBold.copyWith(
                  color: context.colorScheme.onSurface,
                ),
              ),
              TextButton(
                onPressed: () {
                  context
                      .read<SaveRecentSearchSuggestionsCubit>()
                      .clearAllSuggestions();
                },
                child: Text(
                  LocaleKeys.search_deleteAll.tr(context: context),
                  style: AppStyles.textStyle13SemiBold.copyWith(
                    color: context.colors.textHint,
                  ),
                ),
              ),
            ],
          ),

          BlocBuilder<
            SaveRecentSearchSuggestionsCubit,
            SaveRecentSearchSuggestionsState
          >(
            builder: (context, state) {
              if (state is SuccessGetRecentSuggestionsState) {
                return Column(
                  children: state.listOfSugestions.map((e) {
                    return RecentSearchSuggestWidget(
                      lastSearch: e,
                      searchController: widget.searchController,
                    );
                  }).toList(),
                );
              }
              return SizedBox();
            },
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
