import 'package:cached_network_image/cached_network_image.dart';
import 'package:dinexo/Models/CompletedOrdersModel.dart';
import 'package:dinexo/Models/ordermodel.dart';
import 'package:dinexo/Screens/order_details_screens.dart';
import 'package:dinexo/Services/CompletedOrdersService.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:dinexo/manager/new_orders_cubit/my_orders_cubit.dart';
import 'package:dinexo/socket_service.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import '../Local DB/localdb.dart';
import 'completed_order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final database = FirebaseDatabase.instance.ref();
  String id = '';
  String name = '';
  String image = '';
  String restId = '';
  List<Order>? completedOrders = [];
  List<OrderModel> listOfOrders = [];
  bool _loading = true;
  bool _loadingCompleted = true;
  SocketService socket = SocketService();

  Future<void> onDataReceived(List<OrderModel> data) async {
    String resId = await LocalDb.getRestId();
    if (mounted) {
      setState(() {
        listOfOrders.clear();
        for (int i = 0; i < data.length; i++) {
          if (data[i].type == "Home Delivery" &&
              data[i].restaurant!.restaurantId == resId) {
            listOfOrders.add(data[i]);
          }
          print("---> ${listOfOrders.length}");
        }
      });
    }
  }

  @override
  void initState() {
    fetchId();
    socket.connectToSocket();
    socket.onDataReceived = onDataReceived;
    socket.getpreparingorders();
    fetchCompletedOrders();
    super.initState();
  }

  fetchCompletedOrders() async {
    String resId = await LocalDb.getRestId();
    await CompletedOrdersService.getCompletedOrders().then((value) {
      if (value != null) {
        completedOrders = value
            .where((item) => item.restaurant!.restaurantId == resId)
            .toList();
        setState(() => _loading = false);
      }
    });
    setState(() => _loadingCompleted = false);
  }

  fetchId() async {
    id = await LocalDb.getId();
    name = await LocalDb.getName();
    image = await LocalDb.getImage();
    restId = await LocalDb.getRestId();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _loading
        ? Center(child: CircularProgressIndicator())
        : DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                toolbarHeight: 20.0.h,
                automaticallyImplyLeading: false,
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
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: Icon(Icons.arrow_back),
                            ),
                            SizedBox(
                              width: 5.0.w,
                            ),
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
                              width: 4.0.w,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 0.5.h,
                                ),
                                Text(
                                  "Driver",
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
                            tabAlignment: TabAlignment.start,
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
                                text: "Active Order",
                              ),
                              Tab(
                                icon: Container(
                                  width: 50.0.w,
                                  color: Colors.white,
                                ),
                                text: "Completed",
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              body: Container(
                child: TabBarView(
                  children: [
                    getActiveOrders(),
                    _loadingCompleted
                        ? Center(child: CircularProgressIndicator())
                        : getCompletedOrders()
                  ],
                ),
              ),
            ),
          );
  }

  getActiveOrders() {
    return BlocBuilder<MyOrdersCubit, MyOrdersState>(
      builder: (context, state) {
        if (state is MyOrdersIsLoading) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: listOfOrders.length,
          itemBuilder: (context, index) {
            return activeOrderItem(listOfOrders[index], context);
          },
        );
      },
    );
  }

  Widget activeOrderItem(OrderModel listOfOrders, BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
      child: ListTile(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
            side: BorderSide(color: Colors.grey)),
        onTap: () {
          print(listOfOrders.sId!);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OrderDetails(
                listOfOrders: listOfOrders,
                orderId: listOfOrders.sId!,
                onPopCallback: () {
                  socket.onDataReceived = onDataReceived;
                  socket.getpreparingorders();
                  fetchCompletedOrders();
                },
              ),
            ),
          );
        },
        title: Text(
          listOfOrders.orderby!.name!,
          style: TextStyle(
              fontSize: 13.0, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        subtitle: Text(
          listOfOrders.address!,
          style: TextStyle(fontSize: 12.0),
        ),
      ),
    );
  }

  getCompletedOrders() {
    return ListView.builder(
      itemCount: completedOrders!.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
          child: ListTile(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
                side: BorderSide(color: Colors.grey)),
            onTap: () {
              print(index);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CompletedOrderDetails(
                          completedOrder: completedOrders![index],
                        )),
              );
            },
            title: Text(
              completedOrders![index].orderby!.name ?? 'Nan',
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            subtitle: Text(
              completedOrders![index].tableNo ?? 'Nan',
              style: TextStyle(fontSize: 12.0),
            ),
            trailing: Container(
              child: Text(
                '${ConstantText.rssymbol} ${completedOrders![index].totalPrice}',
                style: TextStyle(fontSize: 14.0, color: Kolors.Kcyan),
              ),
            ),
          ),
        );
      },
    );
  }
}
