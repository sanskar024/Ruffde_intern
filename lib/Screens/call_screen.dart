import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:avatar_glow/avatar_glow.dart';

class CallScreen extends StatelessWidget {
  static const String screen_name = "call_screen";

  final String avatar =
      "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 15.0,
              ))),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Container(
          height: 100.0.h,
          color: Colors.black,
          child: Column(
            children: [
              SizedBox(
                height: 10.0.h,
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AvatarGlow(
                      // endRadius: 200.0,
                      startDelay: Duration(milliseconds: 50),
                      glowColor: Colors.white,
                      // showTwoGlows: true,
                      duration: Duration(seconds: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 8.0.h,
                          ),
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 20.0.w,
                            child: CircleAvatar(
                              backgroundColor: Colors.grey[100],
                              backgroundImage: Image.network(
                                avatar,
                                fit: BoxFit.cover,
                              ).image,
                              radius: 19.0.w,
                            ),
                          ),
                          SizedBox(
                            height: 3.0.h,
                          ),
                          Text(
                            "Luis Doney",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17.0,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 1.0.h,
                          ),
                          Text(
                            "Waiter",
                            style: TextStyle(
                                color: Colors.grey.shade300,
                                fontSize: 12.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.only(bottom: 3.0.h),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade400,
                        radius: 9.0.w,
                        child: Center(
                          child: Icon(
                            Icons.volume_off,
                            color: Colors.white,
                            size: 18.0,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 9.0.w,
                          child: Center(
                            child: Icon(
                              Icons.phone_disabled,
                              color: Colors.white,
                              size: 18.0,
                            ),
                          ),
                        ),
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade400,
                        radius: 9.0.w,
                        child: Center(
                          child: Icon(
                            Icons.volume_up,
                            color: Colors.white,
                            size: 18.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
