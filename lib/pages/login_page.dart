import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/pages/dashboard_page.dart';
import 'package:todo/pages/registration_page.dart';
import 'package:todo/utils/app_logo.dart';
import 'package:todo/utils/button.dart';
import 'package:todo/utils/colors.dart';
import 'package:todo/utils/text_field.dart';
import 'package:velocity_x/velocity_x.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  // controllers
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // some control flow
  bool _isNotValidate = false;
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    initSharedPref();
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void loginUser() async {
    if(emailController.text.isEmpty || passwordController.text.isEmpty) {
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
      Uri.parse(dotenv.get('LOGIN')),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse['status']) {
      var myToken = jsonResponse['token'];
      prefs.setString('token', myToken);

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DashboardPage(token: myToken,)),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Wrong Credentials",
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
        // for gradient effect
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
                  "Email Sign-In".text.size(22).color(secondary).make(),
                  const SizedBox(height: 10),
                  
                  // email field
                  MyCustomTextField(
                    hintText: "Email",
                    obscureText: false,
                    controller: emailController,
                    enableSuggestions: false,
                    readOnly: false,
                    errorText: _isNotValidate ? "Enter proper info" : null,
                  ).p4().px24(),

                  // password field
                  MyCustomTextField(
                    hintText: "Password",
                    obscureText: false,
                    controller: passwordController,
                    enableSuggestions: false,
                    readOnly: false,
                    errorText: _isNotValidate ? "Enter proper info" : null,
                  ).p4().px24(),

                  // login
                  MyCustomButton(text: "Login", onTap: loginUser).p16(),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RegistrationPage()),
            );
          },
          child: Container(
            height: 25,
            color: surface,
            child: Center(
              child: HStack([
                "Create a new Account...!  ".text.color(onSurface).make(),
                "Sign Up".text.color(onPrimary).make(),
              ]).centered(),
            ),
          ),
        ),
      ),
    );
  }
}
