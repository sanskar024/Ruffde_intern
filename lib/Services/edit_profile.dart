import 'dart:convert';
import 'package:dio/dio.dart';
import '../Local DB/localdb.dart';

class EditProfile {
  static Future<bool> editingProfile(String newName, String newPhone,
      String newQualification, String newLanguages) async {
    String editUrl = 'https://appruffdeserver.com/staff/edit';
    String token = await LocalDb.loginDetails();

    var dio = Dio();
    dio.options.headers = {'x-auth-token': token};

    JsonEncoder encoder = JsonEncoder.withIndent(' ');
    var body = encoder.convert({
      "name": newName,
      "qualification": newQualification,
      "phone": int.parse(newPhone),
      "language": newLanguages,
    });

    try {
      Response<String> response = await dio.patch(editUrl, data: body);

      print("Status Code EditProfile: ${response.statusCode}");
      print("Response EditProfile: ${response.data}");
      if (response.statusCode == 200) {
        // final Profile editedProfile = profileFromJson(response.data!);
        // return editedProfile;
        return true;
      } else {
        print("Error");
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  static Future<bool> updatingProfilePicture(
    String filePath,
  ) async {
    var dio = Dio();
    String token = await LocalDb.loginDetails();
    dio.options.headers = {'x-auth-token': token};
    String fileName = filePath.split('/').last;
    FormData formData = FormData.fromMap({
      "profileimg": await MultipartFile.fromFile(filePath, filename: fileName),
    });
    var url = 'https://appruffdeserver.com/staff/add/image';
    try {
      Response<String> response = await dio.patch(url, data: formData);
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
