// To parse this JSON data, do
//
//     final salesModel = salesModelFromJson(jsonString);

import 'dart:convert';

List<SalesModel> salesModelFromJson(String str) => List<SalesModel>.from(json.decode(str).map((x) => SalesModel.fromJson(x)));

String salesModelToJson(List<SalesModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SalesModel {
  SalesModel({
    this.name,
    this.amount,
    this.count,
    this.orders,
  });

  String? name;
  int? amount;
  int? count;
  List<Order>? orders;

  factory SalesModel.fromJson(Map<String, dynamic> json) => SalesModel(
    name: json["name"],
    amount: json["amount"],
    count: json["count"],
    orders: List<Order>.from(json["orders"].map((x) => Order.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "amount": amount,
    "count": count,
    "orders": List<dynamic>.from(orders!.map((x) => x.toJson())),
  };
}

class Order {
  Order({
    this.orderStatus,
    this.paymentStatus,
    this.paymentMode,
    this.id,
    this.orderItems,
    this.orderDate,
    this.totalPrice,
    this.referenceId,
  });

  String? orderStatus;
  bool? paymentStatus;
  String? paymentMode;
  String? id;
  List<OrderItem>? orderItems;
  DateTime? orderDate;
  int? totalPrice;
  String? referenceId;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    orderStatus: json["orderStatus"],
    paymentStatus: json["paymentStatus"],
    paymentMode: json["paymentMode"],
    id: json["_id"],
    orderItems: List<OrderItem>.from(json["orderItems"].map((x) => OrderItem.fromJson(x))),
    orderDate: DateTime.parse(json["orderDate"]),
    totalPrice: json["totalPrice"],
    referenceId: json["referenceId"],
  );

  Map<String, dynamic> toJson() => {
    "orderStatus": orderStatus,
    "paymentStatus": paymentStatus,
    "paymentMode": paymentMode,
    "_id": id,
    "orderItems": List<dynamic>.from(orderItems!.map((x) => x.toJson())),
    "orderDate": orderDate!.toIso8601String(),
    "totalPrice": totalPrice,
    "referenceId": referenceId,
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
    id: json["_id"],
    name: json["name"],
    quantity: json["quantity"],
    price: json["price"],
    dish: json["dish"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "quantity": quantity,
    "price": price,
    "dish": dish,
  };
}
