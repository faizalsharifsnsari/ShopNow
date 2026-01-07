import 'package:e_commerce_application/common/Helper/Navigator/app_navigator.dart';
import 'package:e_commerce_application/common/widgets/AppBar/app_bar.dart';
import 'package:e_commerce_application/common/widgets/Buttons/Basic_common_button.dart';
import 'package:e_commerce_application/presentation/auth/Pages/enter_password.dart';
import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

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
            const SizedBox(height: 20),
            _Emailfield(context),
            const SizedBox(height: 20),
            _ContinueButton(context),
          ],
        ),
      ),
    );
  }

  Widget _SigninText(BuildContext context) {
    return const Text(
      'Forget Password',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _Emailfield(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: 'Enter gmail'));
  }

  Widget _ContinueButton(BuildContext context) {
    return BasicCommonButton(
      onPressed: () {
        AppNavigator().push(context, Enteremail());
      },
      title: 'Continue',
    );
  }
}
