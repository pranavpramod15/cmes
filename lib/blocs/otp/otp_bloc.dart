import 'dart:async';

import 'package:cmes/blocs/otp/otp_event.dart';
import 'package:cmes/blocs/otp/otp_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_auth/smart_auth.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  final SmartAuth _smartAuth = SmartAuth.instance;
  Timer? _cooldownTimer;
  static const int _cooldownSeconds = 30;
  int _remaining = 0;

  OtpBloc() : super(OtpInitial()) {
    on<StartListeningOtp>(_onStartListening);
    on<VerifyOtp>(_onVerify);
    on<ResendOtp>(_onResend);
    on<CoolDownTick>(_onCooldownTick);
    on<CoolDownFinished>(_onCooldownFinished); // Add this handler
  }

  Future<void> _onStartListening(
    StartListeningOtp event,
    Emitter<OtpState> emit,
  ) async {
    emit(OtpListening());
    // Start cooldown timer
    _startCooldownTimer(emit);
    final res = await _smartAuth.getSmsWithRetrieverApi();
    if (res.hasData && res.data?.code != null) {
      emit(OtpCodeReceived(res.data!.code!));
      return;
    }

    final consentRes = await _smartAuth.getSmsWithUserConsentApi(
      senderPhoneNumber: event.phoneNumber,
    );
    if (consentRes.hasData && consentRes.data?.code != null) {
      emit(OtpCodeReceived(consentRes.data!.code!));
    } else {
      emit(OtpError(message: consentRes.error.toString()));
    }
  }

  Future<void> _onVerify(VerifyOtp event, Emitter<OtpState> emit) async {
    emit(OtpVerifying());
    await Future.delayed(const Duration(seconds: 1)); // Simulate backend call
    if (event.code == "123456") {
      emit(OtpVerified());
    } else {
      emit(OtpError(message: "Invalid OTP. Please try again."));
    }
  
  }

  Future<void> _onResend(ResendOtp event, Emitter<OtpState> emit) async {
    emit(OtpListening());
    _startCooldownTimer(emit);
  }

  void _onCooldownTick(CoolDownTick event, Emitter<OtpState> emit) {
    emit(OtpCooldown(event.secondsRemaining));
  }

  void _onCooldownFinished(CoolDownFinished event, Emitter<OtpState> emit) {
    emit(OtpInitial());
  }

  void _startCooldownTimer(Emitter<OtpState> emit) {
    _cooldownTimer?.cancel();
    _remaining = _cooldownSeconds; // reset cooldown duration

    emit(OtpCooldown(_remaining)); // emit initial cooldown state

    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining <= 1) {
        timer.cancel();
        add(CoolDownFinished());
      } else {
        _remaining--;
        add(CoolDownTick(_remaining));
      }
    });
  }

  @override
  Future<void> close() {
    _cooldownTimer?.cancel();
    return super.close();
  }
}
