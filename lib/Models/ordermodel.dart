class OrderModel {
  static List<OrderModel> listFromJson(List<dynamic> json) {
    return json.map<OrderModel>((data) => OrderModel.fromJson(data)).toList();
  }

  Restaurant? restaurant;
  Orderby? orderby;
  Location? location;
  String? orderStatus;
  String? waiterStatus;
  bool? paymentStatus;
  String? paymentMode;
  String? signature;
  String? sId;
  String? type;
  String? tableNo;
  List<OrderItems>? orderItems;
  String? orderDate;
  String? address;
  int? taxes;
  int? deliveryCharge;
  int? discount;
  int? totalPrice;
  String? paymentMsg;
  String? paymentTime;
  String? referenceId;
  String? riderid;
  String? waiterid;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? driverid;
  String? driverStatus;

  OrderModel({
    this.restaurant,
    this.orderby,
    this.location,
    this.orderStatus,
    this.paymentStatus,
    this.paymentMode,
    this.signature,
    this.sId,
    this.type,
    this.tableNo,
    this.orderItems,
    this.orderDate,
    this.waiterStatus,
    this.address,
    this.taxes,
    this.deliveryCharge,
    this.discount,
    this.totalPrice,
    this.paymentMsg,
    this.paymentTime,
    this.referenceId,
    this.riderid,
    this.waiterid,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.driverid,
    this.driverStatus,
  });

  OrderModel.fromJson(Map<String, dynamic> json) {
    restaurant = json['restaurant'] != null
        ? Restaurant.fromJson(json['restaurant'])
        : Restaurant();
    orderby =
        json['orderby'] != null ? Orderby.fromJson(json['orderby']) : Orderby();
    location = json['location'] != null
        ? Location.fromJson(json['location'])
        : Location();
    orderStatus = json['orderStatus'] ?? 'Pending';
    waiterStatus = json['waiterStatus'] ?? 'Unavailable';
    paymentStatus = json['paymentStatus'] ?? false;
    paymentMode = json['paymentMode'] ?? 'Cash';
    signature = json['signature'] ?? '';
    sId = json['_id'] ?? '';
    type = json['type'] ?? '';
    tableNo = json['tableNo'] ?? '';
    orderItems = json['orderItems'] != null
        ? List<OrderItems>.from(
            json['orderItems'].map((v) => OrderItems.fromJson(v)))
        : [];
    orderDate = json['orderDate'] ?? '';
    address = json['address'] ?? '';
    taxes = json['taxes'] ?? 0;
    deliveryCharge = json['deliveryCharge'] ?? 0;
    discount = json['discount'] ?? 0;
    totalPrice = json['totalPrice'] ?? 0;
    paymentMsg = json['paymentMsg'] ?? '';
    paymentTime = json['paymentTime'] ?? '';
    referenceId = json['referenceId'] ?? '';
    riderid = json['riderid'] ?? '';
    waiterid = json['waiterid'] ?? '';
    createdAt = json['createdAt'] ?? '';
    updatedAt = json['updatedAt'] ?? '';
    iV = json['__v'] ?? 0;
    driverid = json['driverid'] ?? '';
    driverStatus = json['driverStatus'] ?? 'Not Assigned';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.restaurant != null) {
      data['restaurant'] = this.restaurant!.toJson();
    }
    if (this.orderby != null) {
      data['orderby'] = this.orderby!.toJson();
    }
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    data['orderStatus'] = this.orderStatus;
    data['paymentStatus'] = this.paymentStatus;
    data['paymentMode'] = this.paymentMode;
    data['signature'] = this.signature;
    data['_id'] = this.sId;
    data['type'] = this.type;
    data['tableNo'] = this.tableNo;
    if (this.orderItems != null) {
      data['orderItems'] = this.orderItems!.map((v) => v.toJson()).toList();
    }
    data['orderDate'] = this.orderDate;
    data['address'] = this.address;
    data['taxes'] = this.taxes;
    data['deliveryCharge'] = this.deliveryCharge;
    data['discount'] = this.discount;
    data['totalPrice'] = this.totalPrice;
    data['paymentMsg'] = this.paymentMsg;
    data['paymentTime'] = this.paymentTime;
    data['referenceId'] = this.referenceId;
    data['riderid'] = this.riderid;
    data['waiterid'] = this.waiterid;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['driverid'] = this.driverid;
    data['driverStatus'] = this.driverStatus;
    return data;
  }
}

class Restaurant {
  String? logo;
  String? restaurantId;
  String? name;
  String? address;
  int? phone;

  Restaurant(
      {this.logo, this.restaurantId, this.name, this.address, this.phone});

  Restaurant.fromJson(Map<String, dynamic> json) {
    logo = json['logo'];
    restaurantId = json['restaurantId'];
    name = json['name'];
    address = json['address'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['logo'] = this.logo;
    data['restaurantId'] = this.restaurantId;
    data['name'] = this.name;
    data['address'] = this.address;
    data['phone'] = this.phone;
    return data;
  }
}

class Orderby {
  String? avatar;
  String? userId;
  String? name;
  int? phone;

  Orderby({this.avatar, this.userId, this.name, this.phone});

  Orderby.fromJson(Map<String, dynamic> json) {
    avatar = json['avatar'];
    userId = json['userId'];
    name = json['name'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['avatar'] = this.avatar;
    data['userId'] = this.userId;
    data['name'] = this.name;
    data['phone'] = this.phone;
    return data;
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<double>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['coordinates'] = this.coordinates;
    return data;
  }
}

class OrderItems {
  String? sId;
  String? name;
  int? quantity;
  int? price;
  String? dish;
  String? quantityType;
  String? extras;
  String? status;
  OrderItems({this.sId, this.name, this.quantity, this.price, this.dish});

  OrderItems.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    quantity = json['quantity'];
    price = json['price'].toInt();
    dish = json['dish'];
    quantityType = json['quantitytype'] != null ? json['quantitytype'] : '';
    extras = json['extra'] != null ? json['extra'] : '';
    status = json['itemStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['quantity'] = this.quantity;
    data['price'] = this.price;
    data['dish'] = this.dish;
    return data;
  }
}
