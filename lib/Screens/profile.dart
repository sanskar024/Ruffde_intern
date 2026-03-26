import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/Profile.dart';
import 'package:dinexo/Services/ProfileService.dart';
import 'package:dinexo/Services/change_password_service.dart';
import 'package:dinexo/Services/edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../Utils/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _loading = true;
  bool _editing = false;
  TextEditingController _newPassword = TextEditingController();
  TextEditingController _confirmPassword = TextEditingController();
  bool _visibleOrNot = false;
  bool _visibleOrNot1 = false;
  late String email;

  TextEditingController _newName = TextEditingController();
  TextEditingController _newPhone = TextEditingController();
  TextEditingController _newQualification = TextEditingController();
  TextEditingController _newAddress = TextEditingController();
  TextEditingController _newRating = TextEditingController();
  TextEditingController _newLive = TextEditingController();
  TextEditingController _newLanguages = TextEditingController();
  TextEditingController _newEmail = TextEditingController();
  late Profile? p;

  @override
  void initState() {
    getProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85.0.h,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            _editing ? 'Edit Profile' : 'Profile',
            style: TextStyle(
                fontSize: 14.0,
                color: Colors.black,
                fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0.0,
          actions: [
            MaterialButton(
                child: Text(
                  _editing ? 'Save' : 'Edit',
                  style: TextStyle(
                      color: Kolors.Kcyan,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500),
                ),
                onPressed: () {
                  setState(() {
                    if (_editing) {
                      updateProfile();
                    } else {
                      _editing = true;
                    }
                  });
                })
          ],
        ),
        body: !_loading
            ? ListView(
                children: [
                  Container(
                    height: 17.h,
                    width: 17.h,
                    child: Stack(
                      children: [
                        CachedNetworkImage(
                          imageUrl: p!.profileimg!,
                          imageBuilder: (context, imageProvider) => Container(
                            margin: EdgeInsets.only(top: 1.h, bottom: 1.h),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: CachedNetworkImageProvider(
                                        p!.profileimg!),
                                    fit: BoxFit.cover)),
                          ),
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Center(
                              child: Container(
                            child: CircularProgressIndicator(),
                            decoration: BoxDecoration(shape: BoxShape.circle),
                          )),
                          errorWidget: (context, url, error) => Center(
                              child: Container(
                            child: Icon(Icons.face),
                            decoration: BoxDecoration(shape: BoxShape.circle),
                          )),
                        ),
                        _editing
                            ? Positioned(
                                bottom: 0.5.h,
                                right: 37.w,
                                child: GestureDetector(
                                  onTap: () => _uploadPicture(),
                                  child: CircleAvatar(
                                    backgroundColor: Kolors.Kcyan,
                                    radius: 12.0,
                                    child: Center(
                                      child: Icon(
                                        Icons.camera_alt,
                                        color: Colors.white,
                                        size: 15.0,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Container()
                      ],
                    ),
                  ),
                  ListTile(
                    title: Text(
                      'Name',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.name,
                              controller: _newName,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(
                              p!.name!,
                              style: TextStyle(
                                  fontSize: 12.0, color: Colors.black),
                            ),
                          ),
                  ),
                  ListTile(
                    title: Text(
                      'Phone',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.phone,
                              controller: _newPhone,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(p!.phone!.toString(),
                                style: TextStyle(
                                    fontSize: 12.0, color: Colors.black)),
                          ),
                  ),
                  ListTile(
                    title: Text(
                      'Qualification',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.text,
                              controller: _newQualification,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(p!.qualification!,
                                style: TextStyle(
                                    fontSize: 12.0, color: Colors.black)),
                          ),
                  ),
                  // ListTile(
                  //   title: Text('Address', style: TextStyle(fontSize: 10.0, color: Colors.grey),),
                  //   subtitle: _editing ?
                  //   Padding(
                  //     padding: EdgeInsets.only(bottom: 3.0),
                  //     child: TextField(
                  //       keyboardType: TextInputType.text,
                  //       controller: _newAddress,
                  //       style: TextStyle(decoration: TextDecoration.none, decorationColor: Colors.white),
                  //       decoration: InputDecoration(
                  //         border: UnderlineInputBorder(
                  //             borderSide: BorderSide(color: Colors.grey[300]!)),
                  //         focusedBorder: UnderlineInputBorder(
                  //             borderSide: BorderSide(color: Kolors.Kcyan)),
                  //         enabledBorder: UnderlineInputBorder(
                  //             borderSide: BorderSide(color: Colors.grey[300]!)),
                  //         errorBorder: UnderlineInputBorder(
                  //             borderSide: BorderSide(color: Colors.grey[300]!)),
                  //         focusedErrorBorder: UnderlineInputBorder(
                  //             borderSide: BorderSide(color: Colors.grey[300]!)),
                  //       ),
                  //     ),
                  //   ) : Padding(
                  //     padding: EdgeInsets.only(top : 3.0),
                  //     child: Text(p!.address!, style: TextStyle(fontSize: 12.0, color: Colors.black)),
                  //   ),
                  // ),
                  ListTile(
                    title: Text(
                      'Languages',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.text,
                              controller: _newLanguages,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(p!.language!,
                                style: TextStyle(
                                    fontSize: 12.0, color: Colors.black)),
                          ),
                  ),
                  ListTile(
                    title: Text(
                      'Rating',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.text,
                              enabled: false,
                              controller: _newRating,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                disabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.white)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.grey[300]!)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(p!.rating!.toString(),
                                style: TextStyle(
                                    fontSize: 12.0, color: Colors.black)),
                          ),
                  ),
                  ListTile(
                    title: Text(
                      'Email',
                      style: TextStyle(fontSize: 10.0, color: Colors.grey),
                    ),
                    subtitle: _editing
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 3.0),
                            child: TextField(
                              keyboardType: TextInputType.text,
                              enabled: false,
                              controller: _newEmail,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  decorationColor: Colors.white),
                              decoration: InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.white)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Kolors.Kcyan)),
                                disabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.white)),
                                errorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.white)),
                                focusedErrorBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Colors.white)),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(top: 3.0),
                            child: Text(email,
                                style: TextStyle(
                                    fontSize: 12.0, color: Colors.black)),
                          ),
                  ),
                  _editing
                      ? Container(
                          height: 5.h,
                          margin: EdgeInsets.only(bottom: 5.0, left: 5.0),
                          child: Row(
                            children: [
                              Expanded(
                                  child: MaterialButton(
                                onPressed: () => _changePassword(),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0)),
                                color: Kolors.Kcyan,
                                minWidth: 40.w,
                                padding: EdgeInsets.all(5.0),
                                child: Text(
                                  'Change Password',
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.0),
                                ),
                              )),
                              Expanded(child: Container())
                            ],
                          ),
                        )
                      : Container(),
                  /*_editing ? ListTile(
              title: Text('Change Password', style: TextStyle(fontSize: 12.0, color: Colors.black)),
              onTap: () => _changePassword(),
            ) : Container(),*/
                  /*ListTile(
              title: Text('Rating', style: TextStyle(fontSize: 10.0, color: Colors.grey),),
              subtitle: Text(p!.rating!.toString(), style: TextStyle(fontSize: 12.0, color: Colors.black)),
            ),
            ListTile(
              title: Text('Live', style: TextStyle(fontSize: 10.0, color: Colors.grey),),
              subtitle: Text(p!.live! ? 'Yes' : 'No',  style: TextStyle(fontSize: 12.0, color: Colors.black)),
            ),
            ListTile(
              title: Text('Languages', style: TextStyle(fontSize: 10.0, color: Colors.grey),),
              subtitle: Text(p!.language!, style: TextStyle(fontSize: 12.0, color: Colors.black),),
            ),*/
                  _editing
                      ? Container()
                      : Padding(
                          padding: EdgeInsets.only(
                              top: 15.0, left: 5.0, right: 5.0, bottom: 5.0),
                          child: MaterialButton(
                              elevation: 0.0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0)),
                              color: Colors.white,
                              minWidth: 25.0,
                              padding: EdgeInsets.all(5.0),
                              child: Text(
                                'Log Out',
                                style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500),
                              ),
                              onPressed: () {
                                LocalDb.logout(context);
                              }),
                        )
                ],
              )
            : Center(
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }

  void getProfile() async {
    setState(() {
      _loading = true;
    });
    p = await GetProfileService.getProfile();
    email = await LocalDb.getEmail();
    _newName.text = p!.name!;
    _newPhone.text = p!.phone.toString();
    _newQualification.text = p!.qualification!;
    //  _newAddress.text = p!.address!;
    _newRating.text = p!.rating.toString();
    //  _newLive.text = p!.live! ? 'Yes' : 'No';
    _newLanguages.text = p!.language!;
    _newEmail.text = email;

    setState(() {
      _loading = false;
    });
  }

  void updateProfile() async {
    setState(() {
      _loading = true;
    });
    await EditProfile.editingProfile(_newName.text, _newPhone.text,
            _newQualification.text, _newLanguages.text)
        .then((value) {
      if (value) {
        p!.name = _newName.text;
        p!.phone = int.parse(_newPhone.text);
        p!.qualification = _newQualification.text;
        p!.language = _newLanguages.text;
        final snackBar = SnackBar(content: Text('Profile Edited Successfully'));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else {
        final snackBar = SnackBar(content: Text('An error occurred'));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
    setState(() {
      _loading = false;
      _editing = false;
    });
  }

  void _uploadPicture() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    // if (pickedFile != null) {
    //   File? croppedFile = await ImageCropper().cropImage(
    //       sourcePath: pickedFile.path,
    //       aspectRatioPresets: [
    //         CropAspectRatioPreset.square,
    //       ],
    //       androidUiSettings: AndroidUiSettings(
    //           hideBottomControls: true,
    //           toolbarTitle: 'Crop Image',
    //           toolbarColor: Kolors.Kcyan,
    //           toolbarWidgetColor: Colors.white,
    //           initAspectRatio: CropAspectRatioPreset.original,
    //           lockAspectRatio: false),
    //       iosUiSettings: IOSUiSettings(
    //         minimumAspectRatio: 1.0,
    //       ));
    //   if (croppedFile != null) {
    //     setState(() {
    //       _loading = true;
    //     });
    //     await EditProfile.updatingProfilePicture(croppedFile.path)
    //         .then((value) async {
    //       if (value) {
    //         final snackBar =
    //             SnackBar(content: Text('Image Updated Successfully'));
    //         ScaffoldMessenger.of(context).showSnackBar(snackBar);
    //         getProfile();
    //       } else {
    //         final snackBar = SnackBar(content: Text('An error occurred'));
    //         ScaffoldMessenger.of(context).showSnackBar(snackBar);
    //       }
    //       setState(() {
    //         _loading = false;
    //         _editing = false;
    //       });
    //     });
    //   } else {
    //     final snackBar = SnackBar(content: Text('An error occurred'));
    //     ScaffoldMessenger.of(context).showSnackBar(snackBar);
    //   }
    // } else {
    //   final snackBar = SnackBar(content: Text('An error occurred'));
    //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
    // }
  }

  Future<void> _changePassword() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Change Password'),
              content: SingleChildScrollView(
                  child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: TextField(
                      controller: _newPassword,
                      obscureText: !_visibleOrNot,
                      decoration: InputDecoration(
                        fillColor: Colors.grey[400],
                        suffixIcon: GestureDetector(
                          child: _visibleOrNot
                              ? Icon(
                                  Icons.visibility,
                                  color: Colors.black,
                                )
                              : Icon(
                                  Icons.visibility_off,
                                  color: Colors.black,
                                ),
                          onTap: () {
                            setState(() {
                              _visibleOrNot = !_visibleOrNot;
                            });
                          },
                        ),
                        hintText: 'Enter your new password',
                        border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(2.0.w)),
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: TextField(
                      controller: _confirmPassword,
                      obscureText: !_visibleOrNot1,
                      decoration: InputDecoration(
                        fillColor: Colors.grey[400],
                        hintText: 'Confirm your new password',
                        suffixIcon: GestureDetector(
                          child: _visibleOrNot1
                              ? Icon(
                                  Icons.visibility,
                                  color: Colors.black,
                                )
                              : Icon(
                                  Icons.visibility_off,
                                  color: Colors.black,
                                ),
                          onTap: () {
                            setState(() {
                              _visibleOrNot1 = !_visibleOrNot1;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(2.0.w)),
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                        focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[200]!)),
                      ),
                    ),
                  ),
                ],
              )),
              actions: <Widget>[
                TextButton(
                  child: _loading
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(5.0),
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Text('Accept'),
                  onPressed: () async {
                    if (_newPassword.text == _confirmPassword.text &&
                        _newPassword.text.length > 5) {
                      setState(() {
                        _loading = true;
                      });
                      bool su = await ChangePasswordService.changingPassword(
                          _newPassword.text, _confirmPassword.text);
                      setState(() {
                        _loading = false;
                        _newPassword.clear();
                        _confirmPassword.clear();
                        _editing = false;
                      });
                      if (su) {
                        final snackBar = SnackBar(
                            content: Text('Password Changed Successfully'));
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                      } else {
                        final snackBar =
                            SnackBar(content: Text('An error occurred'));
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                      }
                      Navigator.of(context).pop();
                    } else if (_newPassword.text.length < 6) {
                      final snackBar =
                          SnackBar(content: Text('Password too short'));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    } else {
                      final snackBar = SnackBar(
                          content: Text('Both Passwords do not match'));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    }
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
