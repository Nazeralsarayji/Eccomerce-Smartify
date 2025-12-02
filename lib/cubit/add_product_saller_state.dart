import 'dart:io';

abstract class AddProductState {}

class AddProductInitial extends AddProductState {}

class AddProductLoading extends AddProductState {}

class AddProductSuccess extends AddProductState {}

class AddProductError extends AddProductState {
  final String message;
  AddProductError(this.message);
}

class AddProductImagePicked extends AddProductState {
  final File coverImage;
  final List<File> additionalImages;
  AddProductImagePicked(this.coverImage, this.additionalImages);
}
