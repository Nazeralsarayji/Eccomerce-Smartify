// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:smartify/cubit/search_camera_state.dart';

// import 'package:smartify/services/ai_services.dart';

// class SearchCameraCubit extends Cubit<SearchCameraState> {
//   SearchCameraCubit() : super(((SearchCameraInitial())));

//   final ImagePicker _picker = ImagePicker();

//   // فتح الكاميرا وتحليل المنتج
//   Future<String?> predictProduct() async {
//     emit(SearchCameraLoading()); // تعيين الحالة إلى تحميل

//     final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
//     if (photo != null) {
//       String imagePath = photo.path;

//       // تحليل المنتج باستخدام الذكاء الاصطناعي
//       String? result = await predictProduct(photo, context);

//       emit(SearchCameraLoaded(imagePath, result ?? "منتج غير معروف"));
//     } else {
//       emit(SearchCameraError("لم يتم التقاط صورة"));
//     }
//   }
// }
