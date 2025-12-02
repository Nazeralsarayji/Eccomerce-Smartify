abstract class SearchCameraState {}

class SearchCameraInitial extends SearchCameraState {}

class SearchCameraLoading extends SearchCameraState {}

class SearchCameraLoaded extends SearchCameraState {
  final String imagePath;
  final String detectedProduct;

  SearchCameraLoaded(this.imagePath, this.detectedProduct);
}

class SearchCameraError extends SearchCameraState {
  final String message;
  SearchCameraError(this.message);
}
