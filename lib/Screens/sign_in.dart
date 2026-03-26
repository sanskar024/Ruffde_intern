import 'package:dinexo/Services/SignInService.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'bottom_navigation_bar_screen.dart' as NavBar;
import '../Utils/constants.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController _email = TextEditingController();
  TextEditingController _password = TextEditingController();
  bool _visibleOrNot = true;
  bool _loggingIn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(''),
        backgroundColor: Colors.white,
        elevation: 0.0,
        automaticallyImplyLeading: false,
        /*leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 18.0,
            )),*/
      ),
      body: SingleChildScrollView(
        child: Container(
          height: 100.0.h,
          margin: EdgeInsets.only(left: 5.w, right: 5.w),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 5.h),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Let\'s sign you in.',
                      style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.start,
                    )),
              ),
              Padding(
                padding: EdgeInsets.only(top: 2.h),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Enter Credentials provided by your restaurant.',
                      style: TextStyle(
                        fontSize: 12.0,
                      ),
                    )),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Email',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.0,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 1.h),
                child: TextField(
                  controller: _email,
                  decoration: InputDecoration(
                    fillColor: Colors.grey[400],
                    hintText: 'Enter your email',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(2.0.w)),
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
                padding: EdgeInsets.only(top: 3.h),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Password',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.0,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 1.h),
                child: TextField(
                  controller: _password,
                  obscureText: _visibleOrNot,
                  decoration: InputDecoration(
                    fillColor: Colors.grey[400],
                    suffixIcon: GestureDetector(
                      child: !_visibleOrNot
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
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(2.0.w)),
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
                padding: EdgeInsets.only(top: 0.5.h),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: MaterialButton(
                    onPressed: () {},
                    color: Colors.transparent,
                    elevation: 0.0,
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(color: Kolors.Kcyan, fontSize: 12.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 4.0.h),
                child: Align(
                    alignment: Alignment.center,
                    child: MaterialButton(
                      onPressed: () async {
                        setState(() {
                          _loggingIn = true;
                        });
                        String _loggedIn = await SignInService.signingIn(
                            _email.text.trim(), _password.text);
                        if (_loggedIn == 'Success') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => NavBar.NavigationBar()),
                          );
                        } else {
                          final snackBar = SnackBar(content: Text(_loggedIn));
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        }
                        setState(() {
                          _loggingIn = false;
                        });
                      },
                      color: Kolors.Kcyan,
                      child: _loggingIn
                          ? Padding(
                              padding: EdgeInsets.all(5.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Sign In',
                              style: TextStyle(
                                  fontSize: 12.0, color: Colors.white),
                            ),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
