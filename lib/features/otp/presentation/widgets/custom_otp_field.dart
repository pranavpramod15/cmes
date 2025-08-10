import 'package:cmes/blocs/otp/otp_bloc.dart';
import 'package:cmes/blocs/otp/otp_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

class CustomOtpField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final PinTheme pinTheme;
  final PinTheme errorPinTheme;
  final int length;

  const CustomOtpField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.pinTheme,
    required this.errorPinTheme,
    this.length = 6,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Pinput(
      length: length,
      controller: controller,
      focusNode: focusNode,
      errorPinTheme: errorPinTheme,
      onCompleted: (pin) {
        context.read<OtpBloc>().add(VerifyOtp(pin));
      },
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
      defaultPinTheme: pinTheme,
      focusedPinTheme: pinTheme.copyWith(
        decoration: pinTheme.decoration!.copyWith(
          border: Border.all(color: theme.colorScheme.primary, width: 2),
        ),
      ),
      submittedPinTheme: pinTheme.copyWith(
        decoration: pinTheme.decoration!.copyWith(
          color: theme.colorScheme.primaryContainer,
        ),
      ),
      followingPinTheme: pinTheme,
      pinAnimationType: PinAnimationType.scale,
    );
  }
}
