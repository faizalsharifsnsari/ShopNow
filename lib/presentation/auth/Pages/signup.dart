import 'package:e_commerce_application/common/Helper/Navigator/app_navigator.dart';
import 'package:e_commerce_application/common/widgets/AppBar/app_bar.dart';
import 'package:e_commerce_application/common/widgets/Buttons/Basic_common_button.dart';
import 'package:e_commerce_application/presentation/auth/Pages/enter_password.dart';
import 'package:e_commerce_application/presentation/auth/Pages/signin.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Sign_up extends StatelessWidget {
  const Sign_up({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SigninText(context),

            _firstNamefield(context),
            _lastNamefield(context),

            _Emailfield(context),
            _passwordfield(context),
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
      'Create Account',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _firstNamefield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter First Name'));
  }

  Widget _lastNamefield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter Last Name'));
  }

  Widget _Emailfield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter gmail'));
  }

  Widget _passwordfield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter Password'));
  }

  Widget _ContinueButton(BuildContext context) {
    return BasicCommonButton(
      onPressed: () {
        AppNavigator().push(context, Enteremail());
      },
      title: 'Continue',
    );
  }

  Widget _CreateAccount(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: 'Do you  have an accound?'),
          TextSpan(
            text: 'Signin',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator().push(context, const Signin());
              },
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
