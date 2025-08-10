// login_event.dart
import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends LoginEvent {
  final String phoneNumber;

  LoginSubmitted(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}
