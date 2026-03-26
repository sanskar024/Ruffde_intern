// To parse this JSON data, do
//
//     final salesGraphModel = salesGraphModelFromJson(jsonString);

import 'dart:convert';

List<SalesGraphModel> salesGraphModelFromJson(String str) => List<SalesGraphModel>.from(json.decode(str).map((x) => SalesGraphModel.fromJson(x)));

String salesGraphModelToJson(List<SalesGraphModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SalesGraphModel {
  SalesGraphModel({
    this.day,
    this.onlineSale,
    this.cash,
  });

  String? day;
  int? onlineSale;
  int? cash;

  factory SalesGraphModel.fromJson(Map<String, dynamic> json) => SalesGraphModel(
    day: json["day"],
    onlineSale: json["onlineSale"],
    cash: json["cash"],
  );

  Map<String, dynamic> toJson() => {
    "day": day,
    "onlineSale": onlineSale,
    "cash": cash,
  };
}
