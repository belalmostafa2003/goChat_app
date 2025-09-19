import 'package:chat_app/constants.dart';
import 'package:chat_app/helper/show_snak_bar.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/resgister_page.dart';
import 'package:chat_app/wadgets/custom_Button.dart';
import 'package:chat_app/wadgets/custom_text_faield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static String id = 'LoginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? emailAddress, password;
  bool isLoading = false;
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(
                  height: 250,
                  width: 250,
                  child: Image.asset("assets/images/chat_logo.png"),
                ),
                const Row(
                  children: [Text("Login", style: TextStyle(fontSize: 24))],
                ),
                const SizedBox(height: 20),
                CustomFormTextField(
                  onChanged: (data) {
                    emailAddress = data;
                  },
                  hintText: 'Email',
                  obscureText: false,
                ),
                const SizedBox(height: 8),
                CustomFormTextField(
                  onChanged: (data) {
                    password = data;
                  },
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 25),
                CustomButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() => isLoading = true);
                      try {
                        await loginUser();

                        if (!mounted) return; // ✅ تأكد أن الـ widget لسه موجود

                        Navigator.pushNamed(
                          context,
                          ChatPage.id,
                          arguments: emailAddress,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (!mounted) return;
                        if (e.code == 'user-not-found') {
                          showSnakBar(context, 'No user found for that email.');
                        } else if (e.code == 'wrong-password' ||
                            e.code == 'invalid-credential') {
                          showSnakBar(
                            context,
                            'Wrong password provided for that user.',
                          );
                        } else {
                          showSnakBar(
                            context,
                            e.message ?? 'An unexpected error occurred',
                          );
                        }
                      } catch (e) {
                        if (!mounted) return;
                        showSnakBar(context, 'There was an error');
                      } finally {
                        if (mounted) {
                          setState(() => isLoading = false);
                        }
                      }
                    }
                  },
                  text: 'Login',
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("don't have an account?"),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, ResgisterPage.id);
                      },
                      child: const Text(
                        '  resgister',
                        style: TextStyle(color: kPrimaryColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> loginUser() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailAddress!,
      password: password!,
    );
  }
}
