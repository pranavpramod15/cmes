import 'package:equatable/equatable.dart';

abstract class OtpState extends Equatable {
  const OtpState();

  @override
  List<Object?> get props => [];
}

class OtpInitial extends OtpState {}

class OtpListening extends OtpState {}

class OtpCodeReceived extends OtpState {
  final String code;
  const OtpCodeReceived(this.code);

  @override
  List<Object?> get props => [code];
}

class OtpVerifying extends OtpState {}

class OtpVerified extends OtpState {}

class OtpError extends OtpState {
  final String message;
  const OtpError({this.message = "An error occurred"});

  @override
  List<Object?> get props => [message];
}

class OtpCooldown extends OtpState {
  final int secondsRemaining;
  const OtpCooldown(this.secondsRemaining);

  @override
  List<Object?> get props => [secondsRemaining];
}
