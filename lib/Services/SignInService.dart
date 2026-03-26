import 'dart:convert';
import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/SignInModel.dart';
import 'package:dio/dio.dart';

class SignInService {
  static Future<String> signingIn(String email, String password) async {
    var dio = Dio();
    String signInUrl = 'https://appruffdeserver.com/staff/login';

    try {
      Response<String> response = await dio
          .post(signInUrl, data: {'email': email, 'password': password});
      print("Status Code SignIn: ${response.statusCode}");
      print("Response SignIn: ${response.data}");
      //if (response.statusCode == 200) {
      //   print(response.body);
      if (response.data == 'no Driver found') {
        return 'Incorrect Email';
      } else if (jsonDecode(response.data!)['msg'] == 'password incorrect') {
        return 'Incorrect Password';
      } else {
        final SignInModel? signIn = signInModelFromJson(response.data!);
        //ConstantStrings.x_auth_token = signIn!.token!;
        if(signIn!.stafffind!.role != 'driver'){
          return 'Not a driver';
        }
        print(signIn.token!);
        LocalDb.setLoginDetails(signIn.token, signIn.stafffind!.email,
            signIn.stafffind!.id, signIn.stafffind!.phone, signIn.stafffind!.name!, signIn.stafffind!.profileimg!, signIn.stafffind!.restaurantId!.id);
        return 'Success';
      }
      // } else {
      //   print("Error");
      //   return 'An Error Occurred';
      // }
    } catch (e) {
      return 'Fata Error:- ${e.toString()}';
    }
  }
}
