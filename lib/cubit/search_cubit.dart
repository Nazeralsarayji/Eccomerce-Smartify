import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smartify/services/ai_services.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  final ImagePicker _picker = ImagePicker();

  // فتح الكاميرا والتعرف على المنتج
  Future<void> openCamera(context) async {
    emit(SearchLoading());

    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        final result = await predictProduct(photo, context);
        emit(SearchSuccess(result ?? context));
      } else {
        emit(const SearchFailure('No image selected'));
      }
    } catch (e) {
      emit(SearchFailure(e.toString()));
    }
  }
}
