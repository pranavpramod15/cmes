import 'package:cmes/blocs/login/login_bloc.dart';
import 'package:cmes/blocs/login/login_event.dart';
import 'package:cmes/blocs/login/login_state.dart';
import 'package:cmes/extensions/ui_extensions.dart';
import 'package:cmes/features/otp/presentation/screens/otp_screen.dart';
import 'package:cmes/features/login/presentation/widgets/header_text.dart';
import 'package:cmes/features/login/presentation/widgets/logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController phoneController;
  @override
  void initState() {
    phoneController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: BlocListener<LoginBloc, LoginState>(
          listener:
              (context, state) => {
                if (state is LoginSuccess)
                  {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                OtpScreen(phoneNumber: state.phoneNumber),
                      ),
                    ),
                  }
                else if (state is LoginFailure)
                  {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.error))),
                  },
              },
          child: SingleChildScrollView(
            padding: EdgeInsets.all(context.scaledWidth(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: context.scaledHeight(50)),
                Logo(),
                SizedBox(height: context.scaledHeight(10)),
                HeaderText(
                  title: 'Welcome to CMES',
                  subtitle: 'Enter your credentials to login',
                ),
                SizedBox(height: context.scaledHeight(30)),
                TextField(
                  maxLength: 10,
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    counterText: "",
                    labelText: 'Phone Number',
                    prefixIcon: Icon(FontAwesomeIcons.phone),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: context.scaledHeight(20)),
                BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    if (state is LoginLoading) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          minimumSize: Size(
                            double.infinity,
                            context.scaledHeight(50),
                          ),
                          backgroundColor: const Color.fromRGBO(
                            74,
                            186,
                            175,
                            1,
                          ),
                        ),
                        onPressed: () {},
                        child: Center(
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                      );
                    }

                    return ElevatedButton(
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
                      onPressed: () {
                        final phone = phoneController.text.trim();
                        if (phone.isNotEmpty) {
                          context.read<LoginBloc>().add(LoginSubmitted(phone));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Phone number is empty'),
                            ),
                          );
                        }
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
