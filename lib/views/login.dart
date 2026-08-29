import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hw_4_pages/views/changepswrd.dart';
import 'package:flutter_hw_4_pages/views/registration.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailctlr = TextEditingController();
  TextEditingController pswrdctlr = TextEditingController();

  final formkey = GlobalKey<FormState>();

  String? validate_email(String? v) {
    if (v == null || v.isEmpty) {
      return "Must fill email";
    }
    if (v.length < 9) {
      return "invalid email";
    }
    if (!v.contains("@")) {
      return ("looks like invalid email; @ missing");
    }
    if (v.split("").contains(" ")) {
      return "invalid email: No Space allowed";
    }
    return null;
  }

  String? validatepswrd(String? v) {
    if (v == null || v.isEmpty) {
      return "must fill";
    }
    if (v.length < 8) {
      return "Minimum 8 characters required";
    }
    if (!RegExp(r'[0-9]').hasMatch(v)) {
      return "Minimum 1 numeric value required";
    }
    if (!RegExp(r'[A-Z]').hasMatch(v)) {
      return "Minimum 1 Upper Case required";
    }
    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return "Minimum 1 Lower case required";
    }
    if (!RegExp(r'[@#$&*!]').hasMatch(v)) {
      return "Minimum 1 Special Character Required";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (a, b) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Sure want to Exit?"),
            action: SnackBarAction(
              label: "Yes",
              onPressed: () {
                SystemNavigator.pop();
              },
            ),
          ),
        );
      },
      child: Scaffold(
        appBar: AppBar(title: Text("Login")),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: .end,
              mainAxisAlignment: .center,
              children: [
                SizedBox(height: 24),
                TextFormField(
                  controller: emailctlr,
                  validator: validate_email,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.email),
                    hintText: "Email",
                  ),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: pswrdctlr,
                  validator: validatepswrd,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.key),
                    hintText: "Password",
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Changepswrd()),
                    );
                  },
                  child: Text("Forgot password"),
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: MediaQuery.widthOf(context),
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Login"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(10),
                      ),
                    ),
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Don't have account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegistrationPageHw(),
                          ),
                        );
                      },
                      child: Text("Signup"),
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
