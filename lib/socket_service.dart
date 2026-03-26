import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/ordermodel.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;
  List<OrderModel> OrderList = [];
  late Function(List<OrderModel>) onDataReceived;
  void connectToSocket() async {
    socket = IO.io('ws://appruffdeserver.com', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });
    print(await LocalDb.getId());
    socket.connect();

    print('Connected to server');
    socket.emit(
      'StaffConnection',
      {"id": await LocalDb.getId(), "role": 'driver'},
    );
  }

  void disconnect() => socket.disconnect();

  Future<void> acceptOrder(String orderId) async {
    socket.emitWithAck('driverUpdateStatus', {
      "orderId": orderId,
      "status": "Accepted",
      "driverId": await LocalDb.getId()
    });
  }

  Future<void> DeclineOrder(String orderId) async {
    socket.emitWithAck('driverUpdateStatus', {
      "orderId": orderId,
      "status": "Cancelled",
      "driverId": await LocalDb.getId()
    });
  }

  Future<void> Changestatus(String orderId) async {
    socket.emitWithAck('driverUpdateStatus', {
      "orderId": orderId,
      "status": 'Given',
      "driverId": await LocalDb.getId()
    });
  }

  void Myorders() async {
    socket.emit('orderAcceptedByDriver');
    socket.on('driverAcceptedOrder', (data) {
      OrderList = OrderModel.listFromJson(data);
      final OrderList2 = OrderList.reversed;
      onDataReceived(OrderList2.toList());
    });
  }

  void noncompleteorder() {
    socket.emit('getAllNonCompletedOrders');
    socket.on('nonCompletedOrders', (data) {
      print('nonCompletedOrders received: ');
      OrderList = OrderModel.listFromJson(data);
      final OrderList2 = OrderList.reversed;
      onDataReceived(OrderList2.toList());
    });
  }

  void updateSOstatus(String id, String status, String oId, String UserId) {
    Map<String, dynamic> data = {
      "orderId": oId,
      "statusUpdates": [
        {"itemId": id, "itemStatus": status}
      ],
      "userId": UserId,
      "role": "driver"
    };
    socket.emit('updateItemStatus', data);
  }

  Future<void> getpreparingorders() async {
    socket.emit('getPreparingOrders');
    socket.on('preparingOrders', (data) {
      print('preparingOrders received:  $data');
      OrderList = OrderModel.listFromJson(data);
      final OrderList2 = OrderList.reversed;
      onDataReceived(OrderList2.toList());
    });
  }

  void getacceptedorders() {
    socket.emit('orderAcceptedByDriver');
    socket.on('orderAcceptedByDriver', (data) {
      print('orderAcceptedByDriver received:  $data');
      OrderList = OrderModel.listFromJson(data);
      final OrderList2 = OrderList.reversed;
      onDataReceived(OrderList2.toList());
    });
  }
}
