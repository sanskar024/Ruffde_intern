import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../Models/SalesModel.dart';
import '../Utils/constants.dart';

class DetailedOrdersScreen extends StatefulWidget {
  final List<Order> salesOrders;
  const DetailedOrdersScreen({Key? key, required this.salesOrders})
      : super(key: key);

  @override
  _DetailedOrdersScreenState createState() => _DetailedOrdersScreenState();
}

class _DetailedOrdersScreenState extends State<DetailedOrdersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 8.0.h,
        title: Text(
          "Orders",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12.0),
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
        child: ListView.builder(
          scrollDirection: Axis.vertical,
          physics: ScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.salesOrders.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
              child: ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    side: BorderSide(color: Colors.grey)),
                onTap: () {
                  print(index);
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //       builder: (context) => CompletedOrderDetails(completedOrder: widget.salesOrders![index],)),
                  // );
                },
                title: Text(
                  widget.salesOrders[index].referenceId!,
                  style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                subtitle: Text(
                  widget.salesOrders[index].paymentMode!,
                  style: TextStyle(fontSize: 12.0),
                ),
                trailing: Container(
                  child: Text(
                    '${ConstantText.rssymbol} ${widget.salesOrders[index].totalPrice}',
                    style: TextStyle(fontSize: 14.0, color: Kolors.Kcyan),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
