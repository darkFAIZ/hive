import 'package:flutter/material.dart';
import 'package:hive/data/constants.dart';
import 'package:hive/login_feature/widgets/apple_continue_widget.dart';
import 'package:hive/login_feature/widgets/continue_widget.dart';
import 'package:hive/login_feature/widgets/divider_widget.dart';
import 'package:hive/login_feature/widgets/email_widget.dart';
import 'package:hive/login_feature/widgets/footer_widget.dart';
import 'package:hive/login_feature/widgets/google_continue_widget.dart';
import 'package:hive/map_feature/views/map_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  void handleLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) {
          return MapPage();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 212, 144),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 80),
              Text(
                'HIVE',
                textAlign: TextAlign.center,
                style: KTextStyle.title,
              ),
              SizedBox(height: 80),
              Text(
                'Create an account',
                textAlign: TextAlign.center,
                style: KTextStyle.subTitle,
              ),
              SizedBox(height: 8),
              Text(
                'Enter your email to sign up for this app',
                textAlign: TextAlign.center,
                style: KTextStyle.paragraph,
              ),
              SizedBox(height: 32),
              EmailWidget(),

              SizedBox(height: 16),
              ContinueWidget(
                onPressed: () {
                  handleLogin(context);
                },
              ),
              SizedBox(height: 32),
              DividerWidget(),
              SizedBox(height: 32),
              GoogleContinueWidget(
                onPressed: () {
                  handleLogin(context);
                },
              ),
              SizedBox(height: 16),
              AppleContinueWidget(
                onPressed: () {
                  handleLogin(context);
                },
              ),
              SizedBox(height: 48),
              FooterWidget(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
