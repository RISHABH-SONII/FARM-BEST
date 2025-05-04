part of 'landing_cubit.dart';

abstract class RegisterState{}

class InitialState extends RegisterState {}
class LoadingRegister extends RegisterState {}
class ErrorRegister extends RegisterState {}
class SuccessRegister extends RegisterState {
  final RegisterResponse registerResponse;
  SuccessRegister(this.registerResponse);
}


class ErrorVerifyOtp extends RegisterState {}
class SuccessVerifyOtp extends RegisterState {
  final VerifyOtpResponse otpResponse;
  SuccessVerifyOtp(this.otpResponse);
}


class ErrorResendOtp extends RegisterState {}
class SuccessResendOtp extends RegisterState {
  final ResendOtpResponse otpResponse;
  SuccessResendOtp(this.otpResponse);
}

class OpenTermsAndCondition extends RegisterState {}
