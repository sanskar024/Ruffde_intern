import 'package:dinexo/Screens/call_screen.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ChatScreen extends StatelessWidget {
  static const String screen_name = "chat_screen";

  final String avatar =
      "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all";

  final String avatar2 =
      "https://qph.fs.quoracdn.net/main-qimg-5ad8d009bac86bb227c521fa445d7e68.webp";

  TextEditingController messageTEC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, CallScreen.screen_name);
            },
            child: Padding(
              padding: EdgeInsets.only(right: 5.0.w),
              child: Image.asset(
                "images/phone.png",
                width: 8.0.w,
              ),
            ),
          )
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 9.0.h,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 15.0,
            )),
        flexibleSpace: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          width: 60.0.w,
          height: 9.0.h + MediaQuery.of(context).padding.top,
          child: Row(
            children: [
              SizedBox(
                width: 15.0.w,
              ),
              ClipOval(
                child: Image.network(
                  avatar,
                  fit: BoxFit.cover,
                  width: 12.0.w,
                  height: 12.0.w,
                ),
              ),
              SizedBox(
                width: 3.0.w,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Luis Doney",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 0.5.h,
                  ),
                  Text(
                    "Waiter",
                    style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 9.0,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: 90.0.h - MediaQuery.of(context).padding.top,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 3.0.h,
              ),
              Container(
                margin: EdgeInsets.only(left: 5.0.w),
                height: 5.5.h,
                width: 45.0.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: Kolors.Klightcyan,
                ),
                child: Center(
                  child: Text(
                    "Hello, Where are you?",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 10.0,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 0.5.h, left: 7.0.w),
                child: Text(
                  "23:40",
                  style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 7.0,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 1.0.h,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 5.0.w),
                      height: 34.0.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      width: 50.0.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 1.5.h,
                          ),
                          Container(
                            height: 28.0.h,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: Image.network(avatar2).image)),
                            margin: EdgeInsets.symmetric(horizontal: 1.5.h),
                          ),
                          SizedBox(
                            height: 1.0.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 1.5.h),
                                child: Text(
                                  "Hello, I'am Here",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 1.5.h),
                                child: CircleAvatar(
                                  backgroundColor: Kolors.Kcyan,
                                  radius: 8.0,
                                  child: Center(
                                      child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 9.0,
                                  )),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(top: 0.5.h, right: 7.0.w),
                  child: Text(
                    "23:40",
                    style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 7.0,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5.0.w),
                          margin: EdgeInsets.only(left: 5.0.w),
                          height: 8.0.h,
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade200,
                              ),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8.0.w)),
                              color: Colors.white),
                          width: 73.0.w,
                          child: TextField(
                            controller: messageTEC,
                            style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 13.0,
                                fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                              hintStyle: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.bold),
                              hintText: "Type Here !",
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 1.0.w,
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 5.0.w),
                          child: SizedBox(
                            width: 15.0.w,
                            child: Image.asset(
                              "images/message.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
