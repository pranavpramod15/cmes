import 'package:cmes/blocs/otp/otp_bloc.dart';
import 'package:cmes/blocs/otp/otp_event.dart';
import 'package:cmes/blocs/otp/otp_state.dart';
import 'package:cmes/extensions/ui_extensions.dart';
import 'package:cmes/features/otp/presentation/widgets/custom_otp_field.dart';
import 'package:cmes/features/otp/utils/otp_pin_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({super.key, this.phoneNumber = ''});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late final TextEditingController _pinController;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _pinController = TextEditingController();
    _focusNode = FocusNode();
    context.read<OtpBloc>().add(
      StartListeningOtp(phoneNumber: widget.phoneNumber),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter OTP'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.scaledWidth(20)),
          child: BlocConsumer<OtpBloc, OtpState>(
            listener: (context, state) {
              if (state is OtpVerified) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("OTP Verified!")));
                Navigator.pop(context, true);
              }
              if (state is OtpError) {
                _pinController.clear();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SizedBox(height: context.scaledHeight(20)),
                  Text(
                    'Verify your phone',
                    style: TextStyle(
                      fontSize: context.scaledFont(20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: context.scaledHeight(8)),
                  Text(
                    'We sent a 6-digit code to ${widget.phoneNumber}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: context.scaledHeight(16),
                    ),
                  ),
                  SizedBox(height: context.scaledHeight(28)),
                  CustomOtpField(
                    controller: _pinController,
                    focusNode: _focusNode,
                    pinTheme: buildPinTheme(context),
                    errorPinTheme: buildErrorPinTheme(context),
                    length: 6,
                  ),
                  SizedBox(height: context.scaledHeight(16)),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      minimumSize: Size(
                        double.infinity,
                        context.scaledHeight(50),
                      ),
                      backgroundColor: const Color.fromRGBO(74, 186, 175, 1),
                    ),
                    onPressed:
                        state is OtpVerifying
                            ? null
                            : () => context.read<OtpBloc>().add(
                              VerifyOtp(_pinController.text),
                            ),
                    child:
                        state is OtpVerifying
                            ? SizedBox(
                              height: context.scaledHeight(18),
                              width: context.scaledWidth(18),
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                              ),
                            )
                            : const Text(
                              'Verify',
                              style: TextStyle(color: Colors.white),
                            ),
                  ),
                  SizedBox(height: context.scaledHeight(12)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Didn't receive the code? "),
                      if (state is OtpCooldown)
                        Text(
                          'Resend in ${state.secondsRemaining} s',
                          style: const TextStyle(color: Colors.grey),
                        )
                      else
                        TextButton(
                          onPressed:
                              () => context.read<OtpBloc>().add(ResendOtp()),
                          child: const Text('Resend'),
                        ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context, false);
                      }
                    },
                    child: const Text('Use a different number'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
