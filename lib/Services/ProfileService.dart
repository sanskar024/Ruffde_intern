import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/Profile.dart';
import 'package:http/http.dart' as http;

class GetProfileService {
  static Future<Profile?> getProfile() async {
    String getProfileURL = "https://appruffdeserver.com/staff/ownprofile";

    try {
      String token = await LocalDb.loginDetails();
      final response = await http
          .get(Uri.parse(getProfileURL), headers: {'x-auth-token': token});

      print("Status Code GetProfile: ${response.statusCode}");
      print("Response GetProfile: ${response.body}");
      if (response.statusCode == 200) {
        final Profile? getProfile = profileFromJson(response.body);
        return getProfile!;
      } else {
        print("Error");
      }
    } catch (e) {}

    return null;
  }
}
