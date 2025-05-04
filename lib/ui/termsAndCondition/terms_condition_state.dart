import '../../model/home/home_response.dart';
import '../../model/terms/terms_cond_response.dart';

abstract class TermsConditionState{}

class LoadingTerms extends TermsConditionState {}
class ErrorTerms extends TermsConditionState {}
class SuccessTerms extends TermsConditionState {
  final TermsAndCondResponse termsAndCondResponse;
  SuccessTerms(this.termsAndCondResponse);
}


class ErrorPrivacy extends TermsConditionState {}
class SuccessPrivacy extends TermsConditionState {
  final TermsAndCondResponse termsAndCondResponse;
  SuccessPrivacy(this.termsAndCondResponse);
}