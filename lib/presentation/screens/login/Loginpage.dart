import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userprofile/presentation/screens/home/homescree.dart';
import 'package:userprofile/presentation/screens/login/cubit/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Use ValueNotifier for password visibility in StatelessWidget
  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocProvider(
        create: (context) => LoginCubit(),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Welcome ${state.user.firstName}')),
              );
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => HomeScreen(user: state.user,),
                ),
                 (Route<dynamic> route) => false,
              );
            } else if (state is LoginFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Login Failed: ${state.message}')),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/flower.jpg',
                          height: 250,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Log in',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(hintText: 'Name'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      ValueListenableBuilder<bool>(
                        valueListenable: _isPasswordVisible,
                        builder: (context, isVisible, _) {
                          return TextFormField(
                            controller: passwordController,
                            obscureText: !isVisible,
                            decoration: InputDecoration(
                              hintText: 'Password',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: isVisible ? Colors.grey : Colors.black,
                                ),
                                onPressed: () {
                                  _isPasswordVisible.value = !isVisible;
                                },
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              return null;
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 50),
                      state is LoginLoading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: 350,
                              height: 55,
                              child: ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<LoginCubit>().login(
                                          nameController.text.trim(),
                                          passwordController.text.trim(),
                                        );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                      255, 206, 173, 226),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    side: const BorderSide(
                                      color: Colors.black,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                child: const Text(
                                  'Log in',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                      const SizedBox(height: 20),
                      const Text(
                        'forgot password?',
                        style: TextStyle(
                          color: Color.fromARGB(255, 131, 129, 129),
                        ),
                      ),
                      const SizedBox(height: 30),
                      InkWell(onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => LoginScreen())),
                        child: const Text("Don't have an account? Sign Up",
                            style: TextStyle(
                              color: Color.fromARGB(255, 155, 32, 212),
                            )),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
