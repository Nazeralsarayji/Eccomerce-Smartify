import 'package:equatable/equatable.dart';
import 'package:smartify/model/all_product.dart';

abstract class AllProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AllProductInitial extends AllProductState {}

class AllProductLoading extends AllProductState {}

class AllProductLoaded extends AllProductState {
  final List<AllProduct> allProducts;
  final List<AllProduct> filteredProducts;
  final int selectedIndex;

  AllProductLoaded({
    required this.allProducts,
    required this.filteredProducts,
    required this.selectedIndex,
  });

  @override
  List<Object?> get props => [allProducts, filteredProducts, selectedIndex];

  AllProductLoaded copyWith({
    List<AllProduct>? allProducts,
    List<AllProduct>? filteredProducts,
    int? selectedIndex,
  }) {
    return AllProductLoaded(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

class AllProductError extends AllProductState {
  final String message;

  AllProductError({required this.message});

  @override
  List<Object?> get props => [message];
}
