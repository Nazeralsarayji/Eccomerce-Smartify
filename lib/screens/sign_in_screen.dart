import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smartify/components/buttom_click.dart';
import 'package:smartify/components/change_color_create_accounte.dart';
import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/components/remember_me.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/components/sized_width.dart';
import 'package:smartify/components/text_icone.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/auth_cubit.dart';
import 'package:smartify/cubit/auth_state.dart';
import 'package:smartify/screens/main_screen.dart';

// ignore: must_be_immutable
class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ChangeColorCreateAccount(),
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
                  obscure: true,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const RememberMe(),
                      const Text(
                        'Remember Me',
                        style: TextStyle(
                          fontSize: 14,
                          //   fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedWidth(sized: 0.35),
                      Text(
                        'Forgot Password?',
                        style: TextStyle(
                            fontSize: 14,
                            color: colorblue,
                            fontWeight: FontWeight.bold),
                      )
                    ],
                  ),
                ),
                BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthSuccessState) {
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
                    if (state is AuthLoadingState) {
                      return CircularProgressIndicator();
                    }

                    return ButtomClick(
                      label: 'Login',
                      hight: 49,
                      width: 500,
                      color: colorblue,
                      onTap: () {
                        context.read<AuthCubit>().loginUser(
                              email: emailController.text,
                              password: passwordController.text,
                            );
                      },
                    );
                  },
                ),
                SizedHeight(sized: 0.02),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: colorContainer,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'or Login With',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: colorContainer),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: colorContainer,
                      ),
                    ),
                  ],
                ),
                SizedHeight(sized: 0.02),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: Color(0xffF9F8FD),
                      side: const BorderSide(color: Color(0xffF9F8FD)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: SvgPicture.asset(
                        'assets/icons/flat-color-icons_google.svg'),
                    label: const Text(
                      "Continue With Google",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        // fontWeight: FontWeight.bold,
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
                      side: BorderSide(color: Color(0xffF9F8FD)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: Icon(
                      Icons.person,
                      color: Colors.black,
                      size: 20,
                    ),
                    label: Text(
                      "Continue As Guest",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
