import 'package:flutter/material.dart';

class Changepswrd extends StatefulWidget {
  const Changepswrd({super.key});

  @override
  State<Changepswrd> createState() => _ChangepswrdState();
}

class _ChangepswrdState extends State<Changepswrd> {
  TextEditingController pswrdctlr = TextEditingController();
  TextEditingController confirmpswrdctlr = TextEditingController();

  final formkey = GlobalKey<FormState>();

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

  String? confirmCheck(String? v) {
    if (v == null || v.isEmpty) {
      return "must fill";
    }
    if (pswrdctlr.text.trim() == v) {
      return null;
    }
    return "Password Doesnt Match";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Change Password")),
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
                controller: pswrdctlr,
                validator: validatepswrd,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.key),
                  hintText: "New password",
                ),
              ),
              SizedBox(height: 32),
              TextFormField(
                controller: confirmpswrdctlr,
                validator: confirmCheck,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.key),
                  hintText: "Confirm Password",
                ),
              ),
              SizedBox(height: 32),
              SizedBox(
                width: MediaQuery.widthOf(context),
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    if (formkey.currentState!.validate()) {}
                  },
                  child: Text("Change Password"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                  ),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
 //test  for git