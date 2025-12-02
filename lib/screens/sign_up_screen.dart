import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:smartify/components/change_color_create_accounte.dart';
import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/text_icone.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/auth_state.dart';
import 'package:smartify/screens/main_screen.dart';
import 'package:smartify/screens/sign_up_with_saller_.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccessState) {
            // عند نجاح التسجيل، انتقل إلى MainScreen
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => MainScreen()),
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
              child: Scaffold(
                backgroundColor: Colors.white,
                body: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: ChangeColorCreateAccount(),
                      ),
                      const TextIcone(
                          icon: Icon(Icons.person), label: 'First name'),
                      Customtextfild(
                        keyboardType: TextInputType.name,
                        validator: (val) =>
                            val.isEmpty ? 'Invalid First name' : null,
                        controller: firstnameController,
                        label: 'Enter your first name',
                        obscure: false,
                      ),
                      const TextIcone(
                          icon: Icon(Icons.person), label: 'Last name'),
                      Customtextfild(
                        keyboardType: TextInputType.name,
                        validator: (val) =>
                            val.isEmpty ? 'Invalid Last name' : null,
                        controller: lastnameController,
                        label: 'Enter your last name',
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
                          icon: Icon(FontAwesomeIcons.locationDot),
                          label: 'Address'),
                      Customtextfild(
                        keyboardType: TextInputType.streetAddress,
                        validator: (val) =>
                            val.isEmpty ? 'Invalid Address' : null,
                        controller: addressController,
                        label: 'Enter your Address',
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
                      const TextIcone(
                          icon: Icon(Icons.lock), label: 'Re-enter Password'),
                      Customtextfild(
                        keyboardType: TextInputType.visiblePassword,
                        validator: (val) => val != passwordController.text
                            ? 'Passwords do not match'
                            : null,
                        controller: passwordController,
                        label: 'Re-enter Password',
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
                                  context.read<AuthCubit>().registerUser(
                                        firstName: firstnameController.text,
                                        lastName: lastnameController.text,
                                        email: emailController.text,
                                        password: passwordController.text,
                                        address: addressController.text,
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
                      SizedHeight(sized: 0.03),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SignUpWithSaller()));
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            backgroundColor: Color(0xffF9F8FD),
                            side: const BorderSide(color: Colors.white),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: const Icon(
                            Icons.person,
                            color: Colors.black,
                            size: 20,
                          ),
                          label: const Text(
                            "Continue With Saller",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedHeight(sized: 0.02),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => MainScreen()));
                          },
                          style: ElevatedButton.styleFrom(
                            disabledBackgroundColor: Color(0xffF9F8FD),
                            minimumSize: Size(double.infinity, 50),
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.white),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          // icon: Icon(
                          //   Icons.,
                          //   color: Colors.black,
                          // ),
                          label: Text(
                            "Skip For Now",
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
