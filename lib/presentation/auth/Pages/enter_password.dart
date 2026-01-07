import 'package:e_commerce_application/common/Helper/Navigator/app_navigator.dart';
import 'package:e_commerce_application/common/widgets/Buttons/Basic_common_button.dart';
import 'package:e_commerce_application/presentation/auth/Pages/forgot_password_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Enteremail extends StatelessWidget {
  const Enteremail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SigninText(context),
            const SizedBox(height: 20),
            _Passwordfield(context),
            const SizedBox(height: 20),
            _ContinueButton(context),
            const SizedBox(height: 20),
            _ForgotPassword(context),
          ],
        ),
      ),
    );
  }

  Widget _SigninText(BuildContext context) {
    return const Text(
      'Sign In',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _Passwordfield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter Password'));
  }

  Widget _ContinueButton(BuildContext context) {
    return BasicCommonButton(onPressed: () {}, title: 'Continue');
  }

  Widget _ForgotPassword(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: 'Forgot Password? '),
          TextSpan(
            text: 'Reset',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator().push(context, const ForgotPasswordPage());
              },
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
