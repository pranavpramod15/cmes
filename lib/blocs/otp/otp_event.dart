import 'package:equatable/equatable.dart';

abstract class OtpEvent extends Equatable {
  const OtpEvent();

  @override
  List<Object?> get props => [];
}

class StartListeningOtp extends OtpEvent {
  final String? phoneNumber;
  const StartListeningOtp({this.phoneNumber});
}

class VerifyOtp extends OtpEvent {
  final String code;
  const VerifyOtp(this.code);

  @override
  List<Object?> get props => [code];
}

class ResendOtp extends OtpEvent {}

class CoolDownTick extends OtpEvent {
  final int secondsRemaining;
  const CoolDownTick(this.secondsRemaining);
}

class CoolDownFinished extends OtpEvent {}
