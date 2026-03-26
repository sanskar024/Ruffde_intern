import 'dart:developer';

import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/ordermodel.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:dinexo/Screens/user_map_screen.dart';
import 'package:dinexo/manager/new_orders_cubit/my_orders_cubit.dart';
import 'package:dinexo/socket_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({
    Key? key,
    required this.orderId,
    required this.listOfOrders,
    required this.onPopCallback,
  }) : super(key: key);

  final String orderId;
  final OrderModel listOfOrders;
  final VoidCallback onPopCallback;

  @override
  _OrderDetailsState createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  bool _loading = false;
  String id = '';
  String name = '';
  String restId = '';
  SocketService socket = SocketService();
  getId() async {
    await LocalDb.getId().then((value) {
      setState(() {
        id = value;
        log(id);
      });
    });
  }

  @override
  void initState() {
    log('driverStatus is : ${widget.listOfOrders.driverStatus!}');
    log('orderStatus is : ${widget.listOfOrders.orderStatus!}');

    fetchId();
    socket.connectToSocket();
    super.initState();
  }

  fetchId() async {
    setState(() {
      _loading = true;
    });
    id = await LocalDb.getId();
    name = await LocalDb.getName();
    restId = await LocalDb.getRestId();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<MyOrdersCubit>(context);
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          widget.onPopCallback();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 8.0.h,
          title: Text(
            "Order Details",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16.0),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 15.0,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: _loading
              ? CircularProgressIndicator()
              : Container(
                  color: Colors.white,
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
                            "${widget.listOfOrders.orderItems!.length} Menus",
                            style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 9.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.0.h),
                      Column(
                        children: [
                          Column(
                            children: List.generate(
                                widget.listOfOrders.orderItems!.length,
                                (index) {
                              return Padding(
                                  padding: EdgeInsets.only(bottom: 1.0.h),
                                  child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 5.0.w),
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
                                          // mainAxisAlignment:
                                          //     MainAxisAlignment
                                          //         .spaceBetween,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Container(
                                                child: Text(
                                                  '${widget.listOfOrders.orderItems![index].quantity}x',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 16.0),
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
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    widget
                                                        .listOfOrders
                                                        .orderItems![index]
                                                        .name!,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16.0),
                                                  ),
                                                  SizedBox(height: 0.5.h),
                                                  Text(
                                                    widget
                                                        .listOfOrders
                                                        .orderItems![index]
                                                        .extras!,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 14.0),
                                                  ),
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
                                                      "${ConstantText.rssymbol} ${widget.listOfOrders.orderItems![index].price}",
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
                          Padding(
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
                          SizedBox(height: 1.0.h),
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
                                Text(
                                  widget.listOfOrders.orderby!.name!,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                /*Text(
                                          widget.listOfOrders.userMobile!,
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
                            decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10))),
                            child: Column(
                              children: [
                                Column(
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
                                    SizedBox(height: 1.0.h),
                                    Text(
                                      widget.listOfOrders.address!,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 3.0.w),
                                SizedBox(
                                  height: 60,
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => UserMapScreen(
                                              widget.listOfOrders, id),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.0,
                                        vertical: 10,
                                      ),
                                      margin: EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Kolors.Kcyan,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(5.0.w),
                                        ),
                                      ),
                                      height: 15.0.h,
                                      width: 170,
                                      child: Center(
                                        child: Text(
                                          "View on Map",
                                          style: TextStyle(
                                            color: Colors.grey.shade200,
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          // widget.listOfOrders.driverAssign != false?
                          BlocConsumer<MyOrdersCubit, MyOrdersState>(
                            listener: (context, state) {
                              if (state is MyOrdersStateAccepted) {
                                widget.listOfOrders.driverStatus = "Accepted";
                              }
                              if (state is MyOrdersStateDecline) {
                                widget.listOfOrders.driverStatus = "Cancelled";
                              }
                            },
                            builder: (context, state) {
                              if (state is MyOrdersIsLoading) {
                                return Center(
                                    child: CircularProgressIndicator());
                              }
                              return widget.listOfOrders.driverStatus! ==
                                      'Pending'
                                  ? Container(
                                      margin: EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 15.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          MaterialButton(
                                            onPressed: () {
                                              _declineDialog(
                                                context,
                                                widget.listOfOrders.sId!,
                                                cubit,
                                              );
                                            },
                                            elevation: 0.0,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10.0),
                                            minWidth: 40.w,
                                            color: Colors.grey.shade400,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        10.0)),
                                            child: Text(
                                              'Decline',
                                              style: TextStyle(
                                                  fontSize: 16.0,
                                                  color: Colors.black),
                                            ),
                                          ),
                                          MaterialButton(
                                            onPressed: () {
                                              _confirmDialog(
                                                context,
                                                widget.listOfOrders.sId!,
                                                cubit,
                                              );
                                              setState(() {});
                                            },
                                            elevation: 0.0,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10.0),
                                            minWidth: 40.w,
                                            color: Kolors.Kcyan,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        10.0)),
                                            child: Text(
                                              'Accept',
                                              style: TextStyle(
                                                  fontSize: 16.0,
                                                  color: Colors.white),
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  : widget.listOfOrders.orderStatus ==
                                              'Preparing' &&
                                          widget.listOfOrders.driverStatus ==
                                              'Accepted'
                                      ? Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 10.0, horizontal: 15.0),
                                          child: MaterialButton(
                                            onPressed: () async {
                                              setState(() {
                                                widget.listOfOrders
                                                    .orderStatus = "Completed";
                                              });
                                              await cubit.Changestatus(socket,
                                                  widget.listOfOrders.sId!);
                                            },
                                            elevation: 0.0,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10.0),
                                            minWidth: 40.w,
                                            color: Kolors.Kcyan,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        10.0)),
                                            child: Text(
                                              'Mark Given',
                                              style: TextStyle(
                                                  fontSize: 16.0,
                                                  color: Colors.white),
                                            ),
                                          ),
                                        )
                                      : widget.listOfOrders.orderStatus ==
                                                  'Completed' &&
                                              widget.listOfOrders
                                                      .driverStatus ==
                                                  'Accepted'
                                          ? Container(
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          15.0),
                                                  color: Kolors.Kcyan),
                                              height: 5.h,
                                              width: 75.w,
                                              alignment: Alignment.center,
                                              child: Text(
                                                'Order Completed',
                                                style: TextStyle(
                                                    fontSize: 16.0,
                                                    color: Colors.white),
                                              ),
                                            )
                                          : Container();
                            },
                          )
                        ],
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  void _confirmDialog(
      BuildContext context, String userId, MyOrdersCubit cubit) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 50.0,
                width: 50.0,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.lightBlueAccent.withOpacity(0.4)),
              ),
              Container(
                height: 25.0,
                width: 25.0,
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: Kolors.Kcyan),
                child: Icon(
                  Icons.question_mark_outlined,
                  color: Colors.white,
                  size: 14.0,
                ),
              )
            ],
          ),
          content: Text(
            'Are you sure you want to accept this order ?',
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 5.0),
                  child: MaterialButton(
                    elevation: 0.0,
                    child: Text(
                      'No, Cancel',
                      style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                    ),
                    minWidth: 33.w,
                    color: Colors.grey,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 5.0),
                  child: MaterialButton(
                    elevation: 0.0,
                    child: Text(
                      'Yes, Sure',
                      style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    minWidth: 33.w,
                    color: Kolors.Kcyan,
                    onPressed: () async {
                      await cubit.acceptOrder(socket, widget.listOfOrders.sId!);
                      Navigator.of(context).pop();
                    },
                  ),
                )
              ],
            ),
          ],
        );
      },
    );
  }

  void _declineDialog(
      BuildContext context, String userId, MyOrdersCubit cubit) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 50.0,
                width: 50.0,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.redAccent.withOpacity(0.4)),
              ),
              Container(
                height: 25.0,
                width: 25.0,
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                child: Icon(
                  Icons.question_mark_outlined,
                  color: Colors.white,
                  size: 14.0,
                ),
              )
            ],
          ),
          content: Text(
            'Are you sure you want to decline this order ?',
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 5.0),
                  child: MaterialButton(
                    elevation: 0.0,
                    child: Text(
                      'No, Cancel',
                      style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                    ),
                    minWidth: 33.w,
                    color: Colors.grey,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 5.0),
                  child: MaterialButton(
                    elevation: 0.0,
                    child: Text(
                      'Yes, Sure',
                      style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    minWidth: 33.w,
                    color: Kolors.Kcyan,
                    onPressed: () async {
                      await cubit.acceptOrder(socket, widget.listOfOrders.sId!);
                      Navigator.of(context).pop();
                    },
                  ),
                )
              ],
            ),
          ],
        );
      },
    );
  }
}
