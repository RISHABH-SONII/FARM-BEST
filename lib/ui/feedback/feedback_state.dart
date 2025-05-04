
import '../../model/help/help_response.dart';
import '../../model/pastOrder/my_order_response.dart';

abstract class FeedbackState{}

class InitialState extends FeedbackState {}
class ErrorState extends FeedbackState {}
class FeedbackSuccessState extends FeedbackState {
  final String string;
  FeedbackSuccessState(this.string);
}


