
import 'package:bakulfresh/model/feedback/feedback_request.dart';
import 'package:flutter/cupertino.dart';

import '../../model/apis/api_response.dart';
import '../../repository/IHomeRepository.dart';
import '../../utils/common.dart';
import 'feedback_state.dart';

class FeedbackViewModel with ChangeNotifier {
  FeedbackViewModel({required this.homeRepository});

  final IHomeRepository homeRepository;
  ApiResponse _apiResponse = ApiResponse.initial('Empty data');
  ApiResponse get response {
    return _apiResponse;
  }

  setInitial(){
    _apiResponse = ApiResponse.initial('Empty data');
  }

  giveFeedback(String type, List<String> orderIds ) async {
    Common.showLoader();
    try {
      var req = FeedbackRequest(order_ids: orderIds, feedback: type);
      final data = await homeRepository.feedback(req);
      Common.hideLoader();
      if (data != null) {
        _apiResponse = ApiResponse.completed(FeedbackSuccessState(data));
      } else {
        _apiResponse = ApiResponse.error("error");
      }
    } catch (e) {
      print(e);
      _apiResponse = ApiResponse.error("error");
    }
    notifyListeners();
  }

}