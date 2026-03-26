import 'package:dinexo/Screens/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDb {
  static Future<bool> isLoggedIn() async {
    final pref = await SharedPreferences.getInstance();
    print("Token Details of user: ${pref.getString("token")}");
    return pref.getString("token") != null ? true : false;
  }

  static Future loginDetails() async {
    final pref = await SharedPreferences.getInstance();
    // print(json.decode(pref.getString("login_details")));
    // return json.decode(pref.getString("login_details"));
    return pref.getString("token");
  }

  static Future getEmail() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("email");
  }

  static Future getPhone() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("phone");
  }

  static Future getId() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("id");
  }

  static Future getName() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("name");
  }

  static Future getImage() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("image");
  }

  static Future getRestId() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("restId");
  }

  static Future<void> setLoginDetails(
      token,
      email,
      id,
      phone,
      name,
      image,
      restId) async {
    final pref = await SharedPreferences.getInstance();
    pref.setString("token", token);
    pref.setString("email", email);
    pref.setInt("phone", phone);
    pref.setString("id", id);
    pref.setString("name", name);
    pref.setString("image", image);
    pref.setString("restId", restId);
  }

  static Future<void> logout(BuildContext context) async {
    final pref = await SharedPreferences.getInstance();
    pref.clear();

    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => SignIn()));
  }
}