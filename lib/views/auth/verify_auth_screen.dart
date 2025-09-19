import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/auth/controllers/register_provider.dart';

class VerifyAuthScreen extends StatefulWidget {
  final String email;

  const VerifyAuthScreen({super.key, required this.email});

  @override
  State<VerifyAuthScreen> createState() => _VerifyAuthScreenState();
}

class _VerifyAuthScreenState extends State<VerifyAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<RegisterProvider>(context, listen: false).startInTimer());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RegisterProvider>(context);

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color: AppColors.lilacColor,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lilacColor),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/restPassBg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 250.0),
                  Text(
                    'Check your email',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Check your email, we have sent you the recovery code',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  Pinput(
                    controller: otpController,
                    length: 4,
                    showCursor: true,
                    defaultPinTheme: defaultPinTheme,
                    onCompleted: (pin) {
                      provider.verifyOtp(
                        context: context,
                        otp: otpController.text.trim(),
                        email: widget.email,
                      ).then((_) {
                        otpController.clear();
                        // Timer is stopped in RegisterProvider on success
                      });
                    },
                  ),
                  const SizedBox(height: 25),
                  Text(
                    "00 : ${provider.secondsRemaining.toString().padLeft(2, '0')}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: "Inter",
                      letterSpacing: 2,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 25),
                  provider.isResendLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : provider.isTimerRunning
                      ? const SizedBox()
                      : GestureDetector(
                    onTap: () {
                      if (!provider.isTimerRunning &&
                          !provider.isResendLoading) {
                        provider
                            .resendOtp(
                          context: context,
                          email: widget.email,
                        )
                            .then((_) {
                          provider.startInTimer();
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Please wait, your task is running",
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: AppColors.lilacColor,
                          ),
                        );
                      }
                    },
                    child: RichText(
                      text: const TextSpan(
                        text: "Didn't get a code?",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(
                            text: " Resend",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }
}