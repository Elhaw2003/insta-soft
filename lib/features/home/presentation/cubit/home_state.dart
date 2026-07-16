import 'package:equatable/equatable.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  const HomeSuccess(this.catalog);

  final ReportsCatalogModel catalog;

  @override
  List<Object?> get props => [catalog];
}

class HomeFailure extends HomeState {
  const HomeFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
