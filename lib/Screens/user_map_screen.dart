import 'package:dinexo/Models/ordermodel.dart';
import 'package:dinexo/Screens/call_screen.dart';
import 'package:dinexo/Screens/chat_screen.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import 'package:sizer/sizer.dart';

class UserMapScreen extends StatefulWidget {
  static const String screen_name = "user_map_screen";

  UserMapScreen(this.orderDetail, this.id);
  final OrderModel orderDetail;
  final String id;

  @override
  _UserMapScreenState createState() => _UserMapScreenState();
}

class _UserMapScreenState extends State<UserMapScreen> {
  bool isClicked = true;

  final String avatar =
      "https://pagesix.com/wp-content/uploads/sites/3/2020/10/stephen-amell-1.jpg?quality=80&strip=all";

  Completer<GoogleMapController> _controller = Completer();

  static final CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );

  static final CameraPosition _kLake = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(37.43296265331129, -122.08832357078792),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);

  @override
  Widget build(BuildContext context) {
    //Object? orders =  ModalRoute.of(context)!.settings.arguments;
    //HDModel orders = HDModel.fromMap(jsonDecode(jsonEncode(ModalRoute.of(context)!.settings.arguments)));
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
              color: Colors.black,
              size: 15.0,
            )),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          GoogleMap(
            zoomControlsEnabled: false,
            mapType: MapType.normal,
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
          ),
          isClicked
              ? Container(
                  height: 32.0.h,
                  decoration: BoxDecoration(
                      color: Kolors.Kcyan,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Column(
                    children: [
                      Container(
                          height: 10.0.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  // CircleAvatar(
                                  //   radius: 6.5.w,
                                  //   backgroundColor: Colors.white,
                                  //   child: CircleAvatar(
                                  //     backgroundColor: Colors.white,
                                  //     radius: 6.0.w,
                                  //     backgroundImage: CachedNetworkImageProvider(
                                  //       avatar,
                                  //     ),
                                  //   ),
                                  // ),
                                  // SizedBox(
                                  //   width: 2.0.w,
                                  // ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.orderDetail.orderby!.name!,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 0.5.h,
                                      ),
                                      Text(
                                        "Customer",
                                        style: TextStyle(
                                            color: Colors.grey.shade300,
                                            fontSize: 9.0,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.pushNamed(
                                          context, ChatScreen.screen_name);
                                    },
                                    child: Image.asset("images/chat_bubble.png",
                                        width: 20.0.w),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.pushNamed(
                                          context, CallScreen.screen_name);
                                    },
                                    child: CircleAvatar(
                                        backgroundColor: Colors.white,
                                        radius: 5.5.w,
                                        child: Image.asset(
                                          "images/phone.png",
                                          width: 6.0.w,
                                        )),
                                  )
                                ],
                              )
                            ],
                          )),
                      // SizedBox(
                      //   height: 1.0.h,
                      // ),
                      Divider(
                        color: Colors.grey.shade300,
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            _goToTheLake();
                            isClicked = !isClicked;
                          });
                        },
                        child: Container(
                          height: 8.0.h,
                          child: Center(
                            child: Text(
                              "View Order Details",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0),
                            ),
                          ),
                        ),
                      ),
                      //! fix
                      // widget.orderDetail.driverId == widget.id &&
                      //         widget.orderDetail.orderStatus != 'Delivered'
                      //     ? GestureDetector(
                      //         onTap: () async {
                      //           final database =
                      //               FirebaseDatabase.instance.ref();
                      //           // await database
                      //           //     .child('HomeDelivery')
                      //           //     .child(widget.orderDetail.userId!)
                      //           //     .update({'orderStatus': 'Delivered'});
                      //           List<Map<String, dynamic>> _listOfOrderItems =
                      //               [];
                      //           widget.orderDetail.orderItems!
                      //               .forEach((element) {
                      //             _listOfOrderItems.add({
                      //               "name": "${element.name}",
                      //               "quantity": element.quantity,
                      //               "price": element.price,
                      //               "dish": "${element.id}"
                      //             });
                      //           });
                      //           CompletedOrdersService.postOrderToCompleteOrder(
                      //                   widget.orderDetail.userName!,
                      //                   widget.orderDetail.userAvatar!,
                      //                   widget.orderDetail.userMobile!,
                      //                   widget.orderDetail.userId!,
                      //                   widget.orderDetail.restaurantId,
                      //                   "Home Delivery",
                      //                   widget.orderDetail.tableId,
                      //                   widget.orderDetail.address,
                      //                   0, //tax
                      //                   0, //deliveryCharge
                      //                   0, //discount
                      //                   widget.orderDetail.totalPrice,
                      //                   "Card",
                      //                   widget.orderDetail.txStatus,
                      //                   widget.orderDetail.txMessage,
                      //                   "Wallet",
                      //                   widget.orderDetail.signature,
                      //                   DateTime.now(),
                      //                   widget.orderDetail.refId,
                      //                   widget.orderDetail.resName,
                      //                   widget.orderDetail.resPhone,
                      //                   widget.orderDetail.resLogo,
                      //                   widget.orderDetail.resAdd,
                      //                   _listOfOrderItems,
                      //                   widget
                      //                       .orderDetail.driverId! // Driver Id
                      //                   )
                      //               .then((value) async {
                      //             if (value) {
                      //               await database
                      //                   .child('HomeDelivery')
                      //                   .child(widget.orderDetail.userId!)
                      //                   .remove();

                      //               print('Successfully done');
                      //               int count = 0;
                      //               Navigator.of(context)
                      //                   .popUntil((_) => count++ >= 2);
                      //               setState(() {
                      //                 print('Delivered');
                      //                 widget.orderDetail.orderStatus =
                      //                     'Delivered';
                      //               });
                      //             } else {
                      //               print('An error occurred');
                      //             }
                      //           });
                      //         },
                      //         child: Container(
                      //           height: 6.0.h,
                      //           decoration: BoxDecoration(
                      //               border: Border.all(
                      //                 color: Colors.grey.shade200,
                      //               ),
                      //               borderRadius: BorderRadius.all(
                      //                   Radius.circular(8.0.w)),
                      //               color: Colors.white),
                      //           child: Center(
                      //             child: Text(
                      //               "Order Given",
                      //               style: TextStyle(
                      //                   color: Colors.black,
                      //                   fontWeight: FontWeight.bold,
                      //                   fontSize: 11.0),
                      //             ),
                      //           ),
                      //         ),
                      //       )
                      //     : Container(),
                      widget.orderDetail.orderStatus == 'Delivered'
                          ? Container(
                              height: 6.0.h,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  color: Colors.white),
                              child: Center(
                                child: Text(
                                  "Order Delivered",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11.0,
                                  ),
                                ),
                              ),
                            )
                          : Container()
                    ],
                  ),
                  margin:
                      EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 2.0.h),
                  padding:
                      EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 2.0.h),
                  width: double.infinity,
                )
              : Container(
                  height: 47.0.h,
                  decoration: BoxDecoration(
                      color: Kolors.Kcyan,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Column(
                    children: [
                      Container(
                        height: 10.0.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // CircleAvatar(
                                //   radius: 6.5.w,
                                //   backgroundColor: Colors.white,
                                //   child: CircleAvatar(
                                //     backgroundColor: Colors.white,
                                //     radius: 6.0.w,
                                //     backgroundImage: NetworkImage(
                                //       avatar,
                                //     ),
                                //   ),
                                // ),
                                // SizedBox(
                                //   width: 2.0.w,
                                // ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.orderDetail.orderby!.name!,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 0.5.h,
                                    ),
                                    Text(
                                      "Customer",
                                      style: TextStyle(
                                          color: Colors.grey.shade300,
                                          fontSize: 9.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, ChatScreen.screen_name);
                                  },
                                  child: Image.asset("images/chat_bubble.png",
                                      width: 20.0.w),
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, CallScreen.screen_name);
                                  },
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 5.5.w,
                                    child: Image.asset(
                                      "images/phone.png",
                                      width: 6.0.w,
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      // SizedBox(
                      //   height: 1.0.h,
                      // ),
                      Divider(
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(
                        height: 1.0.h,
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            _goToTheLake();
                            isClicked = !isClicked;
                          });
                        },
                        child: Container(
                          height: 23.0.h,
                          child: Center(
                            child: Column(
                              children: [
                                Text(
                                  "View Order Details",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11.0),
                                ),
                                SizedBox(
                                  height: 2.0,
                                ),
                                Container(
                                  height: 20.h,
                                  child: ListView.builder(
                                    padding: EdgeInsets.only(top: 5.0),
                                    itemCount:
                                        widget.orderDetail.orderItems!.length,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      return Card(
                                        shadowColor: Kolors.Kcyan,
                                        color: Kolors.Kcyan,
                                        elevation: 5,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 5.0.w),
                                          height: 8.0.h,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                  "${widget.orderDetail.orderItems![index].quantity}x",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 10.0),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 4,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      widget
                                                          .orderDetail
                                                          .orderItems![index]
                                                          .name!,
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 10.0),
                                                    ),
                                                    SizedBox(
                                                      height: 0.5.h,
                                                    ),
                                                    Text(
                                                      widget
                                                          .orderDetail
                                                          .orderItems![index]
                                                          .extras!,
                                                      style: TextStyle(
                                                          color: Colors
                                                              .grey.shade300,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 9.0),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        "${ConstantText.rssymbol} ${widget.orderDetail.orderItems![index].price}",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 10.0),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      //! fix
                      // widget.orderDetail.driverId == widget.id &&
                      //         widget.orderDetail.orderStatus != 'Delivered'
                      //     ? GestureDetector(
                      //         onTap: () async {
                      //           final database =
                      //               FirebaseDatabase.instance.ref();
                      //           // await database
                      //           //     .child('HomeDelivery')
                      //           //     .child(widget.orderDetail.userId!)
                      //           //     .update({'orderStatus': 'Delivered'});
                      //           List<Map<String, dynamic>> _listOfOrderItems =
                      //               [];
                      //           widget.orderDetail.orderItems!
                      //               .forEach((element) {
                      //             _listOfOrderItems.add({
                      //               "name": "${element.name}",
                      //               "quantity": element.quantity,
                      //               "price": element.price,
                      //               "dish": "${element.id}"
                      //             });
                      //           });
                      //           CompletedOrdersService.postOrderToCompleteOrder(
                      //             widget.orderDetail.userName!,
                      //             widget.orderDetail.userAvatar!,
                      //             widget.orderDetail.userMobile!,
                      //             widget.orderDetail.userId!,
                      //             widget.orderDetail.restaurantId,
                      //             "Home Delivery",
                      //             widget.orderDetail.tableId,
                      //             widget.orderDetail.address,
                      //             0, //tax
                      //             0, //deliveryCharge
                      //             0, //discount
                      //             widget.orderDetail.totalPrice,
                      //             "Card",
                      //             widget.orderDetail.txStatus,
                      //             widget.orderDetail.txMessage,
                      //             "Wallet",
                      //             widget.orderDetail.signature,
                      //             DateTime.now(),
                      //             widget.orderDetail.refId,
                      //             widget.orderDetail.resName,
                      //             widget.orderDetail.resPhone,
                      //             widget.orderDetail.resLogo,
                      //             widget.orderDetail.resAdd,
                      //             _listOfOrderItems,
                      //             widget.orderDetail.driverId!, // Driver Id
                      //           ).then((value) async {
                      //             if (value) {
                      //               await database
                      //                   .child('HomeDelivery')
                      //                   .child(widget.orderDetail.userId!)
                      //                   .remove();

                      //               print('Successfully done');
                      //               int count = 0;
                      //               Navigator.of(context)
                      //                   .popUntil((_) => count++ >= 2);
                      //             } else {
                      //               print('An error occurred');
                      //             }
                      //           });

                      //           setState(() {
                      //             print('Delivered');
                      //             // widget.orderDetail.orderStatus = 'Delivered';
                      //           });
                      //         },
                      //         child: Container(
                      //           height: 6.0.h,
                      //           decoration: BoxDecoration(
                      //               border: Border.all(
                      //                 color: Colors.grey.shade200,
                      //               ),
                      //               borderRadius: BorderRadius.all(
                      //                   Radius.circular(8.0.w)),
                      //               color: Colors.white),
                      //           child: Center(
                      //             child: Text(
                      //               "Order Given",
                      //               style: TextStyle(
                      //                   color: Colors.black,
                      //                   fontWeight: FontWeight.bold,
                      //                   fontSize: 11.0),
                      //             ),
                      //           ),
                      //         ),
                      //       )
                      //     : Container(),
                    ],
                  ),
                  margin:
                      EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 2.0.h),
                  padding:
                      EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 2.0.h),
                  width: double.infinity,
                )
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: _goToTheLake,
      //   label: Text('To the lake!'),
      //   icon: Icon(Icons.directions_boat),
      // ),
    );
  }

  Future<void> _goToTheLake() async {
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(_kLake));
  }
}
