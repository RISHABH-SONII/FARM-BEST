
import 'package:bakulfresh/repository/IHomeRepository.dart';
import 'package:bakulfresh/repository/IUserRepository.dart';
import 'package:bakulfresh/ui/termsAndCondition/terms_condition_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakulfresh/utils/common.dart';


class TermsConditionCubit extends Cubit<TermsConditionState> {
  TermsConditionCubit({required this.userRepository}) : super(LoadingTerms()){}

  final IUserRepository userRepository;

  getTerms() async {
    Common.showLoader();
    try {
      final result = await userRepository.getTerms();
      Common.hideLoader();
      if (result != null) {
        emit(SuccessTerms(result));
      } else {
        emit(ErrorTerms());
      }
    }catch(e){
      print(e);
      emit(ErrorTerms());
    }
  }

  getPrivacy() async {
    Common.showLoader();
    try {
      final result = await userRepository.getPrivacy();
      Common.hideLoader();
      if (result != null) {
        emit(SuccessPrivacy(result));
      } else {
        emit(ErrorPrivacy());
      }
    }catch(e){
      print(e);
      emit(ErrorPrivacy());
    }
  }

}
