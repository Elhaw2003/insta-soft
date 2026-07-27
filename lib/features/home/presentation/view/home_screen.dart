import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_state.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/home_empty_search_widget.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/home_groups_grid_widget.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/home_header_widget.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/home_search_field_widget.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/shimmer/home_grid_shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadCatalog();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onGroupTap(ReportGroupModel group) {
    switch (group.key) {
      case 'customers':
        context.push(AppRoutes.customersMenu);
      case 'suppliers':
        context.push(AppRoutes.suppliersMenu);
      case 'sales':
        context.push(AppRoutes.salesMenu);
      case 'purchases':
        context.push(AppRoutes.purchasesMenu);
      case 'accounts':
        context.push(AppRoutes.accountsMenu);
      default:
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HomeHeaderWidget(),
              SizedBox(height: AppSpacing.lg),
              HomeSearchFieldWidget(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {});
                  context.read<HomeCubit>().onSearchChanged(value);
                },
                onClear: () {
                  setState(() {});
                  context.read<HomeCubit>().clearSearch();
                },
              ),
              SizedBox(height: AppSpacing.xl),
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    return AnimatedSwitcher(
                      duration: AppDurations.normal,
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: _buildBody(state),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(HomeState state) {
    if (state is HomeLoading || state is HomeInitial) {
      return const HomeGridShimmer(key: ValueKey('home_loading'));
    }

    if (state is HomeSuccess) {
      if (state.catalog.groups.isEmpty) {
        return const HomeEmptySearchWidget(key: ValueKey('home_empty'));
      }

      return SingleChildScrollView(
        key: const ValueKey('home_success'),
        child: HomeGroupsGridWidget(
          groups: state.catalog.groups,
          onGroupTap: _onGroupTap,
        ),
      );
    }

    if (state is HomeFailure) {
      return _buildErrorContent(
        key: ValueKey('home_failure_${state.message}'),
        message: state.message,
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildErrorContent({
    required Key key,
    required String message,
  }) {
    return Center(
      key: key,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
          ),
          SizedBox(height: AppSpacing.xl),
          CustomButtonWidget(
            title: AppStrings.retry,
            onPressed: () => context.read<HomeCubit>().loadCatalog(),
          ),
        ],
      ),
    );
  }
}
