// To parse this JSON data, do
//
//     final profile = profileFromJson(jsonString);

import 'dart:convert';

Profile profileFromJson(String str) => Profile.fromJson(json.decode(str));

String profileToJson(Profile data) => json.encode(data.toJson());

class Profile {
  Profile({
    this.status,
    this.profileimg,
    this.name,
    this.joiningDate,
    this.isAvailable,
    this.qualification,
    this.rating,
    this.numReviews,
    this.token,
    this.id,
    this.restaurantId,
    this.phone,
    this.email,
    this.role,
    this.language,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  String? status;
  String? profileimg;
  String? name;
  DateTime? joiningDate;
  bool? isAvailable;
  String? qualification;
  int? rating;
  int? numReviews;
  String? token;
  String? id;
  RestaurantId? restaurantId;
  int? phone;
  String? email;
  String? role;
  String? language;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    status: json["status"],
    profileimg: json["profileimg"],
    name: json["name"],
    joiningDate: DateTime.parse(json["joiningDate"]),
    isAvailable: json["isAvailable"],
    qualification: json["qualification"],
    rating: json["rating"],
    numReviews: json["numReviews"],
    token: json["token"],
    id: json["_id"],
    restaurantId: RestaurantId.fromJson(json["restaurantId"]),
    phone: json["phone"],
    email: json["email"],
    role: json["role"],
    language: json["language"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "profileimg": profileimg,
    "name": name,
    "joiningDate": joiningDate!.toIso8601String(),
    "isAvailable": isAvailable,
    "qualification": qualification,
    "rating": rating,
    "numReviews": numReviews,
    "token": token,
    "_id": id,
    "restaurantId": restaurantId!.toJson(),
    "phone": phone,
    "email": email,
    "role": role,
    "language": language,
    "createdAt": createdAt!.toIso8601String(),
    "updatedAt": updatedAt!.toIso8601String(),
    "__v": v,
  };
}

class RestaurantId {
  RestaurantId({
    this.logo,
    this.name,
    this.id,
  });

  Logo? logo;
  String? name;
  String? id;

  factory RestaurantId.fromJson(Map<String, dynamic> json) => RestaurantId(
    logo: Logo.fromJson(json["logo"]),
    name: json["name"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "logo": logo!.toJson(),
    "name": name,
    "_id": id,
  };
}

class Logo {
  Logo({
    this.link,
    this.path,
  });

  String? link;
  String? path;

  factory Logo.fromJson(Map<String, dynamic> json) => Logo(
    link: json["link"],
    path: json["path"],
  );

  Map<String, dynamic> toJson() => {
    "link": link,
    "path": path,
  };
}
