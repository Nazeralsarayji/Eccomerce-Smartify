import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartify/components/buttom_click.dart';
import 'package:smartify/components/change_color_create_accounte_saller.dart';
import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/components/text_icone.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/auth_state.dart';
import 'package:smartify/screens/SellerDashboard_screen.dart';

// ignore: must_be_immutable
class SignInWithSallerScreen extends StatelessWidget {
  SignInWithSallerScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ChangeColorCreateAccountSaller(),
                ),
                const TextIcone(
                  icon: Icon(Icons.email),
                  label: 'Email',
                ),
                Customtextfild(
                  label: 'Enter your email',
                  controller: emailController,
                  validator: null,
                  keyboardType: TextInputType.name,
                  obscure: false,
                ),
                const TextIcone(
                  icon: Icon(Icons.lock_open_sharp),
                  label: 'Password',
                ),
                Customtextfild(
                  label: 'Enter your Password',
                  isPassword: true,
                  controller: passwordController,
                  validator: null,
                  keyboardType: TextInputType.visiblePassword,
                  obscure: false,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 14,
                      color: colorblue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthSuccessState) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SellerDashboard(),
                        ),
                      );
                    } else if (state is AuthErrorState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.error)),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is AuthLoadingState) {
                      return CircularProgressIndicator();
                    }

                    return ButtomClick(
                      label: 'Login',
                      hight: 49,
                      width: 500,
                      color: colorblue,
                      onTap: () {
                        context.read<AuthCubit>().loginSaller(
                              email: emailController.text,
                              password: passwordController.text,
                            );
                      },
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
