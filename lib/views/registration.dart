import 'package:flutter/material.dart';
import 'package:flutter_hw_4_pages/utils/validation_utils_easyway.dart';
import 'package:flutter_hw_4_pages/views/login.dart';


class RegistrationPageHw extends StatefulWidget {
  const RegistrationPageHw({super.key});

  @override
  State<RegistrationPageHw> createState() => _RegistrationPageHwState();
}

class _RegistrationPageHwState extends State<RegistrationPageHw> {
  TextEditingController _emailctlr = TextEditingController();
  TextEditingController _pswrdctlr = TextEditingController();
  TextEditingController _namectlr = TextEditingController();
  TextEditingController _phonectlr = TextEditingController();

  var default_gender = Gender.Male;

  final formKey = GlobalKey<FormState>();

  String? confirmphone(String? v) {
    if (v == null || v.isEmpty) {
      return "must fill";
    }
    if (v.length < 10) {
      return "Minimum 10 numbers required";
    }
    if (RegExp(r'[A-Z]').hasMatch(v)) {
      return "Invalid phone  number character not allowed ";
    }
    if (RegExp(r'[a-z]').hasMatch(v)) {
      return "Invalid phone  number character not allowed";
    }
    if (RegExp(r'[@#$&*!]').hasMatch(v)) {
      return "Invalid phone  number special character not allowed";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Center(
                child: TextFormField(
                  controller: _namectlr,
                  validator: validate_name,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    hintText: "Name",
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _emailctlr,
                validator: validate_email,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                keyboardType: .phone,
                maxLength: 10,
                validator: confirmphone,
                controller: _phonectlr,
                decoration: InputDecoration(
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Phone",
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                validator: validatepswrd,
                controller: _pswrdctlr,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Password",
                  prefixIcon: Icon(Icons.key),
                ),
                obscureText: true,
              ),
              SizedBox(height: 8),
              Align(alignment: .centerLeft, child: Text("Gender")),
              RadioGroup(
                groupValue: default_gender,
                onChanged: (Gender? v) {
                  default_gender = v!;
                  setState(() {});
                },
                child: Row(
                  children: [
                    Radio(value: Gender.Male),
                    Text("Male"),
                    SizedBox(width: 5),
                    Radio(value: Gender.Female),
                    Text("Female"),
                    SizedBox(width: 5),
                    Radio(value: Gender.Others),
                    Text("Others"),
                  ],
                ),
              ),
              SizedBox(height: 10),

              SizedBox(
                width: MediaQuery.widthOf(context),
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {}
                  },
                  child: Text("Register"),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(borderRadius: .circular(5)),
                  ),
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text("Already have an account ?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text("Login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum Gender { Male, Female, Others }
