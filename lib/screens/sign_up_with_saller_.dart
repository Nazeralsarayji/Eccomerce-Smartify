import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smartify/components/change_color_create_accounte_saller.dart';
import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/components/text_icone.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/auth_state.dart';
import 'package:smartify/screens/SellerDashboard_screen.dart';

class SignUpWithSaller extends StatefulWidget {
  const SignUpWithSaller({super.key});

  @override
  State<SignUpWithSaller> createState() => _SignUpWithSallerState();
}

class _SignUpWithSallerState extends State<SignUpWithSaller> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccessState) {
            print('Registration Successful!');
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SellerDashboard()),
            );
          } else if (state is AuthErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Form(
            key: formKey,
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: ChangeColorCreateAccountSaller(),
                      ),
                      const TextIcone(icon: Icon(Icons.person), label: 'Name'),
                      Customtextfild(
                        keyboardType: TextInputType.name,
                        validator: (val) => val.isEmpty ? 'Invalid Name' : null,
                        controller: nameController,
                        label: 'Enter your name',
                        obscure: false,
                      ),
                      const TextIcone(icon: Icon(Icons.email), label: 'Email'),
                      Customtextfild(
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) =>
                            val.isEmpty ? 'Invalid email' : null,
                        controller: emailController,
                        label: 'Enter your email',
                        obscure: false,
                      ),
                      const TextIcone(
                          icon: Icon(Icons.phone_android_rounded),
                          label: 'Phone Number'),
                      Customtextfild(
                        keyboardType: TextInputType.phone,
                        validator: (val) =>
                            val.length < 10 ? 'Invalid phone number' : null,
                        controller: phoneController,
                        label: 'Enter your phone number',
                        obscure: false,
                      ),
                      const TextIcone(
                          icon: Icon(Icons.lock), label: 'Password'),
                      Customtextfild(
                        keyboardType: TextInputType.visiblePassword,
                        validator: (val) =>
                            val.length < 8 ? 'Invalid password' : null,
                        controller: passwordController,
                        label: 'Enter your Password',
                        isPassword: true,
                        obscure: true,
                      ),
                      state is AuthLoadingState
                          ? Center(
                              child:
                                  CircularProgressIndicator(color: colorblue),
                            )
                          : ElevatedButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().registerSaller(
                                        name: nameController.text,
                                        email: emailController.text,
                                        password: passwordController.text,
                                        phone: phoneController.text,
                                      );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorblue, // لون الخلفية
                                foregroundColor: Colors.white, // لون النص
                                padding: const EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 150),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      12), // تعديل شكل الحواف
                                ),
                              ),
                              child: const Text(
                                'Sign Up',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                            ),
                    ]),
              ),
            ),
          );
        },
      ),
    );
  }
}
