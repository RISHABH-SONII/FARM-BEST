
import '../../model/help/help_response.dart';
import '../../model/pastOrder/my_order_response.dart';

abstract class HelpState{}

class InitialState extends HelpState {}

class LoadingHelp extends HelpState {}
class ErrorHelp extends HelpState {}
class SuccessHelp extends HelpState {
  final HelpResponse  helpResponse;
  SuccessHelp(this.helpResponse);
}
