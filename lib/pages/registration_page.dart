import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:todo/pages/login_page.dart';
import 'package:todo/utils/app_logo.dart';
import 'package:todo/utils/button.dart';
import 'package:todo/utils/colors.dart';
import 'package:todo/utils/text_field.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class RegistrationPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // for text
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // control flow
  bool _isNotValidate = false;

  // register user
  void registerUser() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      setState(() {
        _isNotValidate = true;
      });
      return;
    }

    setState(() {
      _isNotValidate = false;
    });

    Map<String, String> regBody = {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };

    var response = await http.post(
      Uri.parse(dotenv.get('REGISTER')),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse['status']) {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Something went wrong",
            style: TextStyle(color: error, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          backgroundColor: onSurface,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // same crap here
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [onSurface, surface],
              begin: FractionalOffset.topLeft,
              end: FractionalOffset.bottomCenter,
              stops: [0.0, 0.9],
              tileMode: TileMode.mirror,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const AppLogo(),
                  const SizedBox(height: 10),
                  "Create Your Account".text.size(22).color(secondary).make(),
                  const SizedBox(height: 10),

                  // Email field
                  MyCustomTextField(
                    hintText: "Email",
                    obscureText: false,
                    controller: emailController,
                    enableSuggestions: false,
                    readOnly: false,
                    errorText: _isNotValidate ? "Enter proper info" : null,
                  ).p4().px24(),

                  // Password field
                  TextField(
                    textAlign: TextAlign.center,
                    cursorColor: tertiary,
                    style: TextStyle(
                      color: onPrimary,
                      fontSize: 16,
                      fontFamily: "Geist_Pixel",
                    ),
                    controller: passwordController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: onSurface),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: onPrimary),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.copy, color: onPrimary),
                        onPressed: () {
                          final data = ClipboardData(
                            text: passwordController.text,
                          );
                          Clipboard.setData(data);
                        },
                      ),
                      prefixIcon: IconButton(
                        icon: Icon(Icons.password, color: onPrimary),
                        onPressed: () {
                          String passGen = generatePassword();
                          passwordController.text = passGen;
                          setState(() {});
                        },
                      ),
                      filled: true,
                      fillColor: secondary,
                      errorStyle: TextStyle(color: error),
                      errorText: _isNotValidate ? "Enter Proper Info" : null,
                      hintText: "Password",
                      hintFadeDuration: Duration(milliseconds: 700),
                      hintStyle: TextStyle(color: onSurface),
                    ),
                  ).p4().px24(),

                  // Register btn
                  MyCustomButton(text: "Register", onTap: registerUser).p16(),

                  // to sign in page
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: HStack([
                      "Already have an Account...?  ".text
                          .color(onSurface)
                          .make(),
                      "Sign In".text.color(onPrimary).make(),
                    ]).centered(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String generatePassword() {
  String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  String lower = 'abcdefghijklmnopqrstuvwxyz';
  String numbers = '1234567890';
  String symbols = '!@#\$%^&*()<>,./';

  String password = '';

  int passLength = 20;

  String seed = upper + lower + numbers + symbols;

  List<String> list = seed.split('').toList();

  Random rand = Random();

  for (int i = 0; i < passLength; i++) {
    int index = rand.nextInt(list.length);
    password += list[index];
  }
  return password;
}
