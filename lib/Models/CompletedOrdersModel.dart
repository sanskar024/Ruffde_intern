// To parse this JSON data, do
//
//     final orderHistoryModel = orderHistoryModelFromJson(jsonString);

import 'dart:convert';

List<OrderHistoryModel> orderHistoryModelFromJson(String str) =>
    List<OrderHistoryModel>.from(
        json.decode(str).map((x) => OrderHistoryModel.fromJson(x)));

String orderHistoryModelToJson(List<OrderHistoryModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class OrderHistoryModel {
  OrderHistoryModel({
    this.type,
    this.orders,
  });

  String? type;
  List<Order>? orders;

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) =>
      OrderHistoryModel(
        type: json["type"] ?? '',
        orders: json["orders"] != null
            ? List<Order>.from(json["orders"].map((x) => Order.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "orders": List<dynamic>.from(orders!.map((x) => x.toJson())),
      };
}

class Order {
  Order({
    this.restaurant,
    this.orderby,
    this.location,
    this.orderStatus,
    this.paymentStatus,
    this.paymentMode,
    this.signature,
    this.id,
    this.type,
    this.tableNo,
    this.orderItems,
    this.orderDate,
    this.address,
    this.taxes,
    this.deliveryCharge,
    this.discount,
    this.totalPrice,
    this.paymentMsg,
    this.paymentTime,
    this.referenceId,
    this.waiterid,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Restaurant? restaurant;
  Orderby? orderby;
  Location? location;
  String? orderStatus;
  bool? paymentStatus;
  String? paymentMode;
  String? signature;
  String? id;
  String? type;
  String? tableNo;
  List<OrderItem>? orderItems;
  DateTime? orderDate;
  String? address;
  int? taxes;
  int? deliveryCharge;
  int? discount;
  int? totalPrice;
  String? paymentMsg;
  DateTime? paymentTime;
  String? referenceId;
  String? waiterid;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        restaurant: json["restaurant"] != null
            ? Restaurant.fromJson(json["restaurant"])
            : Restaurant(),
        orderby: json["orderby"] != null
            ? Orderby.fromJson(json["orderby"])
            : Orderby(),
        location: json["location"] != null
            ? Location.fromJson(json["location"])
            : Location(),
        orderStatus: json["orderStatus"] ?? 'Pending',
        paymentStatus: json["paymentStatus"] ?? false,
        paymentMode: json["paymentMode"] ?? 'Cash',
        signature: json["signature"] ?? '',
        id: json["_id"] ?? '',
        type: json["type"] ?? '',
        tableNo: json["tableNo"] ?? '',
        orderItems: json["orderItems"] != null
            ? List<OrderItem>.from(
                json["orderItems"].map((x) => OrderItem.fromJson(x)))
            : [],
        orderDate: json["orderDate"] != null
            ? DateTime.parse(json["orderDate"])
            : DateTime.now(),
        address: json["address"] ?? '',
        taxes: json["taxes"] ?? 0,
        deliveryCharge: json["deliveryCharge"] ?? 0,
        discount: json["discount"] ?? 0,
        totalPrice: json["totalPrice"] ?? 0,
        paymentMsg: json["paymentMsg"] ?? '',
        paymentTime: json["paymentTime"] != null
            ? DateTime.parse(json["paymentTime"])
            : DateTime.now(),
        referenceId: json["referenceId"] ?? '',
        waiterid: json["waiterid"] ?? '',
        createdAt: json["createdAt"] != null
            ? DateTime.parse(json["createdAt"])
            : DateTime.now(),
        updatedAt: json["updatedAt"] != null
            ? DateTime.parse(json["updatedAt"])
            : DateTime.now(),
        v: json["__v"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "restaurant": restaurant!.toJson(),
        "orderby": orderby!.toJson(),
        "location": location!.toJson(),
        "orderStatus": orderStatus,
        "paymentStatus": paymentStatus,
        "paymentMode": paymentMode,
        "signature": signature,
        "_id": id,
        "type": type,
        "tableNo": tableNo,
        "orderItems": List<dynamic>.from(orderItems!.map((x) => x.toJson())),
        "orderDate": orderDate!.toIso8601String(),
        "address": address,
        "taxes": taxes,
        "deliveryCharge": deliveryCharge,
        "discount": discount,
        "totalPrice": totalPrice,
        "paymentMsg": paymentMsg,
        "paymentTime": paymentTime!.toIso8601String(),
        "referenceId": referenceId,
        "waiterid": waiterid,
        "createdAt": createdAt!.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
        "__v": v,
      };
}

class Location {
  Location({
    this.type,
    this.coordinates,
  });

  String? type;
  List<double>? coordinates;

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        type: json["type"] ?? '',
        coordinates: json["coordinates"] != null
            ? List<double>.from(json["coordinates"].map((x) => x.toDouble()))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": List<dynamic>.from(coordinates!.map((x) => x)),
      };
}

class OrderItem {
  OrderItem({
    this.id,
    this.name,
    this.quantity,
    this.price,
    this.dish,
  });

  String? id;
  String? name;
  int? quantity;
  int? price;
  String? dish;

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        id: json["_id"] ?? '',
        name: json["name"] ?? '',
        quantity: json["quantity"] ?? 0,
        price: json["price"] != null ? json["price"].toInt() : 0,
        dish: json["dish"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "quantity": quantity,
        "price": price,
        "dish": dish,
      };
}

class Orderby {
  Orderby({
    this.avatar,
    this.userId,
    this.name,
    this.phone,
  });

  String? avatar;
  String? userId;
  String? name;
  int? phone;

  factory Orderby.fromJson(Map<String, dynamic> json) => Orderby(
        avatar: json["avatar"] ?? '',
        userId: json["userId"] ?? '',
        name: json["name"] ?? '',
        phone: json["phone"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "avatar": avatar,
        "userId": userId,
        "name": name,
        "phone": phone,
      };
}

class Restaurant {
  Restaurant({
    this.logo,
    this.restaurantId,
    this.name,
    this.address,
    this.phone,
  });

  String? logo;
  String? restaurantId;
  String? name;
  String? address;
  int? phone;

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        logo: json["logo"] ?? '',
        restaurantId: json["restaurantId"] ?? '',
        name: json["name"] ?? '',
        address: json["address"] ?? '',
        phone: json["phone"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "logo": logo,
        "restaurantId": restaurantId,
        "name": name,
        "address": address,
        "phone": phone,
      };
}
