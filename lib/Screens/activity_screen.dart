import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Screens/orders_screen.dart';
import 'package:dinexo/Screens/sales_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../Utils/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({Key? key}) : super(key: key);

  @override
  _ActivityScreenState createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  bool _loading = false;
  String id = '';
  String name = '';
  String image = '';

  @override
  void initState() {
    fetchIdAndName();
    super.initState();
  }

  fetchIdAndName() async {
    setState(() {
      _loading = true;
    });
    id = await LocalDb.getId();
    name = await LocalDb.getName();
    image = await LocalDb.getImage();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85.0.h,
      child: Scaffold(
        body: _loading
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                margin: EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        alignment: Alignment.center,
                        margin: EdgeInsets.all(15.w),
                        child: Column(
                          children: [
                            ClipOval(
                                child: CachedNetworkImage(
                              imageUrl: image,
                              height: 14.0.w,
                              width: 14.0.w,
                              fit: BoxFit.cover,
                              errorWidget: (context, error, x) {
                                return Container(
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.face_rounded,
                                    size: 12.0.w,
                                  ),
                                );
                              },
                            )),
                            SizedBox(
                              height: 5.0,
                            ),
                            Text(
                              name,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 5.0,
                            ),
                            Text(
                              "Driver",
                              style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => OrdersScreen()),
                              );
                            },
                            child: Container(
                              width: 100.w,
                              height: 23.h,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xffDAD5D5)),
                                  borderRadius: BorderRadius.circular(10.0)),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    flex: 10,
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(10.0),
                                              topLeft: Radius.circular(10.0)),
                                          color: Colors.white),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.input,
                                            color: Kolors.Kgreen,
                                          ),
                                          SizedBox(
                                            height: 7.0,
                                          ),
                                          Text(
                                            'New Orders',
                                            style: TextStyle(
                                                fontSize: 14.0,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(10.0),
                                              bottomRight:
                                                  Radius.circular(10.0)),
                                          color: Kolors.Kcyan),
                                      child: Text(
                                        '',
                                        style: TextStyle(
                                            fontSize: 12.0,
                                            color: Colors.white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 10.0),
                            decoration: BoxDecoration(
                                border: Border.all(color: Color(0xffDAD5D5)),
                                borderRadius: BorderRadius.circular(10.0)),
                            child: ListTile(
                              leading: Container(
                                height: 40.0,
                                width: 40.0,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Kolors.Kcyan),
                              ),
                              title: Text(
                                'Sales Report',
                                style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                              subtitle: Text(
                                '120 Sales in total',
                                style: TextStyle(
                                    fontSize: 10.0, color: Colors.grey),
                              ),
                              trailing: MaterialButton(
                                minWidth: 5.0,
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SalesReport()),
                                  );
                                },
                                child: Icon(
                                  Icons.arrow_right_alt_outlined,
                                  color: Colors.white,
                                ),
                                color: Colors.black,
                                shape: CircleBorder(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
