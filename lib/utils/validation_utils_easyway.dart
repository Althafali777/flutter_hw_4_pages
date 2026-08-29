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

String? validate_name(String? v) {
  if (v == null || v.isEmpty) {
    return "Must fill name";
  }
  if (v.length < 2) {
    return "Must use 2 letters";
  }
  if (RegExp(r'[0-9]').hasMatch(v)) {
    return "No number allowed in name";
  }
  return null;
}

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

// FOR IMPORTING VALIDATION TO REGISTRATION PAGE WITH QUICK FIX

//VALIDATOR FOR PHONE NUMBER GENERAL PURPOSE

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
