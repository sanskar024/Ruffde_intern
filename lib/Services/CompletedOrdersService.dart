import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/CompletedOrdersModel.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

class CompletedOrdersService {
  static Future<List<Order>?> getCompletedOrders() async {
    String getCOURL = "https://appruffdeserver.com/staff/driver/orderhistory";
    String token = await LocalDb.loginDetails();
    final response =
        await http.get(Uri.parse(getCOURL), headers: {'x-auth-token': token});
    print(token);
    print("Status Code GetSales: ${response.statusCode}");
    print("Response GetSales: ${response.body}");
    if (response.statusCode == 200) {
      final List<OrderHistoryModel?> getCO =
          orderHistoryModelFromJson(response.body);
      for (var i in getCO) {
        return i!.orders;
      }
      // return getCO!;
    } else {
      print("Error");
    }
    return null;
  }

  // static Future<CompletedOrdersModel?> getActiveOrders() async {
  //   String getCompletedOrdersURL =
  //       "https://appruffdeserver.com/staff/driver/orderhistory";

  //   try {
  //     String token = await LocalDb.loginDetails();
  //     final response = await http.get(Uri.parse(getCompletedOrdersURL),
  //         headers: {'x-auth-token': token});

  //     print("Status Code GetCompletedOrders: ${response.statusCode}");
  //     print("Response GetCompletedOrders: ${response.body}");
  //     if (response.statusCode == 200) {
  //       final CompletedOrdersModel? getCompletedOrders =
  //           completedOrdersModelFromJson(response.body);
  //       return getCompletedOrders!;
  //     } else {
  //       print("Error");
  //     }
  //   } catch (e) {}

  //   return null;
  // }

  static Future<bool> postOrderToCompleteOrder(
      final String userName,
      final String userAvatar,
      final String userContact,
      final String userID,
      final restId,
      final type,
      final tableNo,
      final address,
      final taxes, //neede
      final deliveryCharges, //needed
      final discount, // needed
      final totalPrice,
      final paymentType, // needed
      final paymentStatus,
      final paymentMessage,
      final paymentMode, // needed
      final signature,
      final paymentTime,
      final refId,
      final resName,
      final resPhone,
      final resLogo,
      final resAddress,
      final List oderItems,
      final String driverid) async {
    String postToCompleteOrderUrl =
        "https://appruffdeserver.com/order/addorderbydriver";
    var dio = Dio();
    final String token = await LocalDb.loginDetails();
    print(token);
    dio.options.headers = {'x-auth-token': '$token'};
    // print('$userName, $userContact, $userID');
    print(driverid);
    print({
      "type": "$type",
      "tableNo": "$tableNo",
      "restaurant": {
        "restaurantId": restId,
        "name": resName,
        "logo": resLogo,
        "address": resAddress,
        "phone": resPhone
      },
      "orderby": {
        "userId": "$userID",
        "name": "$userName",
        "phone": int.tryParse(userContact) ?? 0,
        "avatar": "$userAvatar"
      },
      "location": {
        "type": "Point",
        "coordinates": [2.1555, 69.69]
      },
      "orderItems": oderItems,
      "address": "$address",
      "taxes": taxes,
      "deliveryCharge": deliveryCharges,
      "discount": discount,
      "totalPrice": totalPrice,
      "paymentType": "$paymentType",
      "paymentStatus": true,
      "paymentMsg": "$paymentMessage",
      "paymentMode": "$paymentMode",
      "signature": "$signature",
      "paymentTime": "$paymentTime",
      "referenceId": "$refId",
      "riderid": "$driverid",
    });
    try {
      Response<String> result = await dio.post(postToCompleteOrderUrl, data: {
        "type": "$type",
        "tableNo": "$tableNo",
        "restaurant": {
          "restaurantId": restId,
          "name": resName,
          "logo": resLogo,
          "address": resAddress,
          "phone": resPhone
        },
        "orderby": {
          "userId": "$userID",
          "name": "$userName",
          "phone": int.tryParse(userContact) ?? 0,
          "avatar": "$userAvatar"
        },
        "location": {
          "type": "Point",
          "coordinates": [2.1555, 69.69]
        },
        "orderItems": oderItems,
        "address": "$address",
        "taxes": taxes,
        "deliveryCharge": deliveryCharges,
        "discount": discount,
        "totalPrice": totalPrice,
        "paymentType": "$paymentType",
        "paymentStatus": true,
        "paymentMsg": "$paymentMessage",
        "paymentMode": "$paymentMode",
        "signature": "$signature",
        "paymentTime": "$paymentTime",
        "referenceId": "$refId",
        "riderid": "$driverid",
      });
      return true;
    } catch (e) {
      print('Error in Post For Complete Order API:- $e');
      return false;
    }
  }
}
