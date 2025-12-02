import 'package:equatable/equatable.dart';
import 'package:smartify/model/featured_deal.dart';

abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Map<String, String>> categories;
  final List<FeaturedDeal> featuredDeals;
  final List<Map<String, String>> sellerData;

  HomeLoaded({
    required this.categories,
    required this.featuredDeals,
    required this.sellerData,
  });

  @override
  List<Object?> get props => [categories, featuredDeals];
}

class HomeError extends HomeState {
  final String message;

  HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}

class HomeUpdatedGovernorate extends HomeState {
  final String selectedGovernorate;

  HomeUpdatedGovernorate(this.selectedGovernorate);

  @override
  List<Object?> get props => [selectedGovernorate];
}
