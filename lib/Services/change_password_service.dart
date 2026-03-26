import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:http/http.dart' as http;


class ChangePasswordService {
  static Future<bool> changingPassword(String password, String confirmPassword) async {
    String signInUrl = 'https://appruffdeserver.com/staff/changePassword';

    try {
      String token = await LocalDb.loginDetails();
      final response = await http.patch(
          Uri.parse(signInUrl),
          body: {
            'password' : password,
            'confpassword' : confirmPassword
          },
          headers: {'x-auth-token': token});
      print("Status Code ChangePassword: ${response.statusCode}");
      print("Response ChangePassword: ${response.body}");
      if (response.statusCode == 200) {
        print(response.body);
        return true;

      } else {
        print("Error");
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}