//Equatable يجعل الكائنات قابلة للمقارنة بناءً على القيم بدلاً من مراجع الذاكرة.
//قلل من إعادة بناء UI غير الضروري في Bloc و Cubit. للواجهة
//إذا استدعى updatePrice(1200), سيتم إعادة بناء UI فقط لأن السعر تغير.
import 'package:equatable/equatable.dart';
import 'package:smartify/model/get_product.dart';

abstract class ProductCardDetailsState extends Equatable {
  const ProductCardDetailsState();

  @override
  List<Object?> get props => [];
}

class ProductCardDetailsInitial extends ProductCardDetailsState {}

class ProductCardDetailsLoading extends ProductCardDetailsState {}

class ProductCardDetailsLoaded extends ProductCardDetailsState {
  final DataModel product;
  final String selectedImage;
  final bool isSpecificationsSelected;

  const ProductCardDetailsLoaded(
      {required this.product,
      required this.selectedImage,
      this.isSpecificationsSelected = true});
  @override
  List<Object?> get props => [product, selectedImage];
  ProductCardDetailsLoaded copyWith({
    DataModel? product,
    String? selectedImage,
    bool? isSpecificationsSelected,
  }) {
    return ProductCardDetailsLoaded(
      product: product ?? this.product,
      selectedImage: selectedImage ?? this.selectedImage,
      isSpecificationsSelected:
          isSpecificationsSelected ?? this.isSpecificationsSelected,
    );
  }
}

class ProductCardDetailsError extends ProductCardDetailsState {
  final String message;

  const ProductCardDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProductCardDetailsTabChanged extends ProductCardDetailsState {
  final bool isSpecificationsSelected;

  const ProductCardDetailsTabChanged(this.isSpecificationsSelected);

  // @override
  // List<Object?> get props => [isSpecificationsSelected];
}
