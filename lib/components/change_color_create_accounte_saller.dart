import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/auth_state.dart';

import 'package:smartify/screens/sign_in_with_saller.dart';

import 'package:smartify/screens/sign_up_with_saller_.dart';

class ChangeColorCreateAccountSaller extends StatelessWidget {
  const ChangeColorCreateAccountSaller({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        bool isSignInSelected = state is AuthSignInState;

        return Row(
          children: [
            // Sign in
            InkWell(
              onTap: () {
                context.read<AuthCubit>().selectSignIn();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SignInWithSallerScreen()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sign in',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isSignInSelected ? colorblue : Colors.black,
                    ),
                  ),
                  // الخط السفلي
                  if (isSignInSelected)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      height: 2,
                      width: 60,
                      color: colorblue,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 20), // مسافة بين النصوص
            // Sign up
            InkWell(
              onTap: () {
                context.read<AuthCubit>().selectSignUp();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignUpWithSaller(),
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sign up',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: !isSignInSelected ? colorblue : Colors.black,
                    ),
                  ),
                  // الخط السفلي
                  if (!isSignInSelected)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      height: 2,
                      width: 60,
                      color: colorblue,
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
