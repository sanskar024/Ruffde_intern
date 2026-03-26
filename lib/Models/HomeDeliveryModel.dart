class HDModel {
  String? userId;
  String? orderId;
  String? userName;
  String? address;
  String? orderStatus;
  String? restaurantId;
  int? totalPrice;
  String? createdAt;
  String? userMobile;
  String? tableId;
  String? signature;
  String? txMessage;
  String? txStatus;
  String? refId;
  String? userAvatar;
  String? resAdd;
  String? resLogo;
  String? resName;
  int? resPhone;
  bool? driverAssign;
  String? driverName;
  String? driverId;
  List<HDModelOderItem>? orderItems;

  HDModel(
      {this.userId,
        this.orderId,
        this.userName,
        this.address,
        this.orderStatus,
        this.restaurantId,
        this.totalPrice,
        this.createdAt,
        this.userMobile,
        this.tableId,
        this.orderItems,
        this.driverAssign,
        this.driverName,
        this.driverId,
        this.refId,
        this.signature,
        this.userAvatar,
        this.resName,
        this.resAdd,
        this.resLogo,
        this.resPhone,
        this.txMessage,
        this.txStatus});

  static getMapReturnList(Map<dynamic, dynamic> mapVal) {
    List<HDModelOderItem> list = [];
    mapVal.forEach((key, value) {
      list.add(HDModelOderItem.fromRTDB(value));
    });
    return list;
  }

  factory HDModel.fromMap(Map<String, dynamic> snapshot) {
    return HDModel(
        userId: snapshot['userId'],
        orderId: snapshot['orderId'],
        userName: snapshot['userName'],
        orderItems: getMapReturnList(snapshot["orderItems"]),
        restaurantId: snapshot['restaurantId'],
        totalPrice: snapshot['totalPrice'],
        orderStatus: snapshot["orderStatus"],
        address: snapshot["address"],
        createdAt: snapshot['createdAt'],
        userMobile: snapshot['userMobile'],
        tableId: snapshot['tableId'],
        driverAssign: snapshot['assignedDriver'],
        driverName: snapshot['driverName'],
        driverId: snapshot['driverId'],
        refId: snapshot['refrenceId'],
        txMessage: snapshot['txMessage'],
        txStatus: snapshot['txStatus'],
        signature: snapshot['signature'],
        resAdd: snapshot["resAdd"],
        resLogo: snapshot["resLogo"],
        resName: snapshot["resName"],
        resPhone: snapshot["resPhone"],
        userAvatar: snapshot["userAvatar"]);
  }
}

class HDModelOderItem {
  HDModelOderItem({
    this.extras,
    this.id,
    this.name,
    this.price,
    this.quantity,
    this.quantityType,
    this.status,
  });

  String? extras;
  String? id;
  String? name;
  int? price;
  int? quantity;
  String? quantityType;
  String? status;

  factory HDModelOderItem.fromRTDB(Map<dynamic, dynamic> data) {
    return HDModelOderItem(
        extras: data["extras"],
        id: data["id"],
        name: data["name"],
        price: data["price"],
        quantity: data["quantity"],
        quantityType: data["quantitytype"],
        status: data["status"]);
  }
}