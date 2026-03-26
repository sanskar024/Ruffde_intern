import 'dart:convert';
import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/HomeDeliveryModel.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  static const String screen_name = "dashboard_screen";
  late String id;
  bool _loading = false;

  @override
  void initState() {
    fetchId();
    super.initState();
  }

  fetchId() async {
    setState(() {
      _loading = true;
    });
    id = await LocalDb.getId();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String avatar =
        "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all";

    return _loading
        ? CircularProgressIndicator()
        : DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                toolbarHeight: 20.0.h,
                flexibleSpace: Container(
                  height: 20.0.h + MediaQuery.of(context).padding.top,
                  color: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: 16.0.h,
                        padding: EdgeInsets.only(top: 4.0.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 5.0.w,
                            ),
                            ClipOval(
                              child: Image.network(
                                avatar,
                                fit: BoxFit.cover,
                                width: 14.0.w,
                                height: 14.0.w,
                              ),
                            ),
                            SizedBox(
                              width: 4.0.w,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Luis Doney",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 0.5.h,
                                ),
                                Text(
                                  "Waiter",
                                  style: TextStyle(
                                      color: Colors.grey.shade400,
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          child: TabBar(
                              unselectedLabelColor: Colors.grey,
                              labelColor: Colors.black,
                              indicatorColor: Kolors.Kcyan,
                              indicatorPadding: EdgeInsets.only(top: 1.0.h),
                              labelPadding: EdgeInsets.only(bottom: 1.0.h),
                              isScrollable: true,
                              labelStyle: TextStyle(
                                  fontSize: 11.0, fontWeight: FontWeight.bold),
                              unselectedLabelStyle: TextStyle(fontSize: 11.0),
                              tabs: [
                                Tab(
                                  icon: Container(
                                    width: 50.0.w,
                                    color: Colors.white,
                                  ),
                                  text: "Active Order " +
                                      "(" +
                                      orders_list.length.toString() +
                                      ")",
                                ),
                                Tab(
                                  icon: Container(
                                    width: 50.0.w,
                                    color: Colors.white,
                                  ),
                                  text: "Completed",
                                )
                              ]),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              body: Container(
                  child: TabBarView(children: [
                GetScreens(context, id),
                Center(
                  child: Text(
                    'No Orders Received Yet!!!!',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff192D4C)),
                  ),
                ),
              ])),
            ),
          );
  }
}

final orders_list = [
  {
    "name": "Wyne George",
    "address": "140 /, Priyadarshni Bldg., Ghatkopar",
    "avatar_url":
        "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all"
  },
  {
    "name": "Louis",
    "address": "Mamachi Wadi, Opp. Darshan Colour Lab",
    "avatar_url":
        "https://img.cinemablend.com/filter:scale/quill/0/7/2/0/b/5/0720b52d2a2bb6d61b4b3824a8b4a238468fd962.jpg?mw=600"
  },
  {
    "name": "Hill Roman",
    "address": "Gokhale Rd., Opp. Samasth Bhandar, Nagauri",
    "avatar_url":
        "https://tvline.com/wp-content/uploads/2014/10/the-originals-marcel.jpg?w=514"
  },
  {
    "name": "Lisa",
    "address": "M 59 Ground Floor",
    "avatar_url": "https://assets.puzzlefactory.pl/puzzle/364/163/original.jpg"
  },
  {
    "name": "Kite",
    "address": "140 /, Priyadarshni Bldg, Ghatkopar",
    "avatar_url":
        "https://image.freepik.com/free-photo/beautiful-young-woman-sitting-green-garden_1304-4813.jpg"
  },
  {
    "name": "Alfred Rickster",
    "address": "Mamachi Wadi, Opp. Darshan Colour Lab",
    "avatar_url": "https://img.wattpad.com/cover/87375344-288-k917861.jpg"
  },
];

class GetContainer extends StatelessWidget {
  final cellName;
  final cellAddress;
  final cellOrderId;

  GetContainer({this.cellAddress, this.cellName, this.cellOrderId});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 1.0.h),
      height: 8.0.h,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300, width: 1),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 60.0.w,
            padding: EdgeInsets.only(left: 5.0, right: 5.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cellName,
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 11.0,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                Text(
                  cellAddress,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 9.0,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Container(
            child: Text(
              cellOrderId,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 10.0,
                  fontWeight: FontWeight.w500),
            ),
          )
        ],
      ),
    );
  }
}

Widget GetScreens(BuildContext context, String id) {
  final database = FirebaseDatabase.instance.ref();
  final homeDelivery = database.child('HomeDelivery');
  return FirebaseAnimatedList(
      defaultChild: Center(
        child: Text(
          'No Orders Received Yet!!!!',
          style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
              color: Color(0xff192D4C)),
        ),
      ),
      query: homeDelivery.orderByChild('driverId').equalTo(id),
      itemBuilder: (context, snapshot, animation, index) {
        final listOfOrders =
            HDModel.fromMap(jsonDecode(jsonEncode(snapshot.value)));
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(1, 0),
            end: Offset(0, 0),
          ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.bounceOut,
              reverseCurve: Curves.bounceIn)),
          child: GetContainer(
            cellAddress: listOfOrders.address,
            cellName: listOfOrders.userName,
            cellOrderId: listOfOrders.orderId,
          ),
        );
      });
  /*return Container(
    padding: EdgeInsets.only(top: 2.0.h, bottom: 0),
    color: Colors.white,
    height: 70.0.h,
    child: ListView.builder(
      itemCount: orders_list.length,
      itemBuilder: (BuildContext context, int index) {
        return GetContainer(
          cellAddress: orders_list[index]["address"],
          cellAvatar: orders_list[index]["avatar_url"],
          cellName: orders_list[index]["name"],
        );
      },
    ),
  );*/
}
