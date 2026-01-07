import 'package:e_commerce_application/common/Helper/Navigator/app_navigator.dart';
import 'package:e_commerce_application/common/widgets/AppBar/app_bar.dart';
import 'package:e_commerce_application/common/widgets/Buttons/Basic_common_button.dart';
import 'package:e_commerce_application/presentation/auth/Pages/enter_password.dart';
import 'package:e_commerce_application/presentation/auth/Pages/signup.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(hideBack: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SigninText(context),
            const SizedBox(height: 20),
            _Emailfield(context),
            const SizedBox(height: 20),
            _ContinueButton(context),
            const SizedBox(height: 20),
            _CreateAccount(context),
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

  Widget _Emailfield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter gmail'));
  }

  Widget _ContinueButton(BuildContext context) {
    return BasicCommonButton(
      onPressed: () {
        AppNavigator().push(context, const Enteremail());
      },
      title: 'Continue',
    );
  }

  Widget _CreateAccount(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: 'Don`t you  have an accound?'),
          TextSpan(
            text: 'Create one',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator().push(context, const Sign_up());
              },
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
