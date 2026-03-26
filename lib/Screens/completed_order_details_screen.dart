import 'package:cached_network_image/cached_network_image.dart';
import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/CompletedOrdersModel.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CompletedOrderDetails extends StatefulWidget {
  final Order completedOrder;
  const CompletedOrderDetails({Key? key, required this.completedOrder})
      : super(key: key);

  @override
  _CompletedOrderDetailsState createState() => _CompletedOrderDetailsState();
}

class _CompletedOrderDetailsState extends State<CompletedOrderDetails> {
  String id = '';
  bool _loading = false;
  String name = '';
  final orders = FirebaseDatabase.instance.ref().child('HomeDelivery');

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
    name = await LocalDb.getName();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 8.0.h,
        title: Text(
          "Order Details",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 15.0,
            )),
      ),
      body: SingleChildScrollView(
        child: _loading
            ? CircularProgressIndicator()
            : Container(
                color: Colors.white,
                height: 100.0.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 5.0.w, right: 3.0.w),
                          child: Text(
                            "Order Summary",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          "${widget.completedOrder.orderItems!.length} Menus",
                          style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 9.0,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 2.0.h,
                    ),
                    Column(
                      children: [
                        Column(
                          children: List.generate(
                              widget.completedOrder.orderItems!.length,
                              (index) {
                            return Padding(
                                padding: EdgeInsets.only(bottom: 1.0.h),
                                child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.0.w),
                                    height: 9.0.h,
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 5.0.w, vertical: 1.0.h),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10))),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              child: Text(
                                                '${widget.completedOrder.orderItems![index].quantity}x',
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14.0),
                                              ),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   width: 5.0.w,
                                          // ),
                                          Expanded(
                                            flex: 7,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  widget.completedOrder
                                                      .orderItems![index].name!,
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 14.0),
                                                ),
                                                // SizedBox(
                                                //   height: 0.5.h,
                                                // ),
                                                // Text(
                                                //   widget.completedOrder.orderItems![index].extras!,
                                                //   style: TextStyle(
                                                //       color: Colors.grey.shade300,
                                                //       fontWeight: FontWeight.bold,
                                                //       fontSize: 10.0),
                                                // ),
                                              ],
                                            ),
                                          ),
                                          // SizedBox(width: 30.0.w),
                                          Expanded(
                                            flex: 2,
                                            child: Container(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "${ConstantText.rssymbol} ${widget.completedOrder.orderItems![index].price}",
                                                    style: TextStyle(
                                                        color: Kolors.Kcyan,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16.0),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ])));
                          }),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 1.0.h),
                          child: Divider(
                            color: Colors.grey.shade200,
                            thickness: 2.0.w,
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.only(
                              left: 5.0.w, right: 3.0.w, top: 1.0.h),
                          child: Text(
                            "Personal Customer",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 1.0.h,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 5.0.w, vertical: 1.0.h),
                          padding: EdgeInsets.symmetric(horizontal: 5.0.w),
                          height: 10.0.h,
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: 10.w,
                                height: 10.w,
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        widget.completedOrder.orderby!.avatar ??
                                            '',
                                    fit: BoxFit.cover,
                                    errorWidget: (context, s, x) =>
                                        Icon(Icons.person_outline_outlined),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 3.w,
                              ),
                              Text(
                                widget.completedOrder.orderby!.name ?? 'Nan',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              /*Text(
                                        orderDetails.userMobile!,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w500),
                                      ),*/
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 5.0.w, vertical: 1.0.h),
                          padding: EdgeInsets.symmetric(horizontal: 5.0.w),
                          height: 10.0.h,
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Address",
                                      style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 1.0.h,
                                    ),
                                    Text(
                                      widget.completedOrder.address!,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 3.0.w),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
      ),
    );
  }
}
