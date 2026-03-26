import 'package:dinexo/Utils/constants.dart';
import 'package:dinexo/Screens/sales_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class MainPage extends StatelessWidget {
  static const String screen_name = "main_page_screen";

  @override
  Widget build(BuildContext context) {
    final String _avatar_url =
        "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all";

    return Container(
      height: 85.0.h,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 15.0.h,
            ),
            Center(
              child: ClipOval(
                child: Image.network(
                  _avatar_url,
                  width: 18.0.w,
                  height: 18.0.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 1.0.h),
              child: Text(
                "Luis Doney",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 1.0.h),
              child: Text(
                "Driver",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 5.0.h,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 5.0.w),
              height: 22.0.h,
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(12))),
              child: Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.light_mode,
                          color: Colors.green.shade400,
                        ),
                        SizedBox(
                          height: 1.0.h,
                        ),
                        Text(
                          "New Order",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 12.0,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12)),
                      color: Kolors.Kcyan,
                    ),
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        "12 New Orders",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ))
                ],
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, SalesReport.screen_name);
              },
              child: Container(
                margin:
                    EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 1.5.h),
                height: 11.0.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircleAvatar(
                            backgroundColor: Kolors.Kcyan,
                            radius: 3.0.h,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 1.2.h,
                              child: Icon(
                                Icons.bar_chart,
                                size: 2.0.h,
                                color: Kolors.Kcyan,
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Sales Report",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "120 Sales Total",
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: CircleAvatar(
                        radius: 1.8.h,
                        backgroundColor: Colors.black,
                        child: Icon(
                          Icons.arrow_forward,
                          size: 2.0.h,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
