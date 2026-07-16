import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/features/home/data/repo/home_repo.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._homeRepo) : super(const HomeInitial());

  final HomeRepo _homeRepo;
  Timer? _searchDebounce;
  String _currentQuery = '';

  String get currentQuery => _currentQuery;

  Future<void> loadCatalog({String? query}) async {
    _currentQuery = query?.trim() ?? _currentQuery;
    emit(const HomeLoading());

    final result = await _homeRepo.getReportsCatalog(
      query: _currentQuery.isEmpty ? null : _currentQuery,
    );
    result.fold(
      (failure) => emit(HomeFailure(failure.message)),
      (catalog) => emit(HomeSuccess(catalog)),
    );
  }

  void onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(AppDurations.searchDebounce, () {
      loadCatalog(query: value);
    });
  }

  void clearSearch() {
    _searchDebounce?.cancel();
    loadCatalog(query: '');
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
