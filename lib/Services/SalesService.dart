import 'package:dinexo/Local%20DB/localdb.dart';
import 'package:dinexo/Models/SalesGraphModel.dart';
import 'package:dinexo/Models/SalesModel.dart';
import 'package:http/http.dart' as http;

class SalesService {
  static Future<List<SalesGraphModel>> getSalesGraph() async {
    try {
      String token = await LocalDb.loginDetails();
      final response = await http.get(
          Uri.parse("https://appruffdeserver.com/staff/driver/graph"),
          headers: {'x-auth-token': token});
      print("Status Code GetSalesGraph: ${response.statusCode}");
      print("Response GetSalesGraph: ${response.body}");
      if (response.statusCode == 200) {
        final List<SalesGraphModel> getSalesGraph =
            salesGraphModelFromJson(response.body);
        return getSalesGraph;
      } else {
        print("Error");
      }
    } catch (e) {}

    return [];
  }

  static Future<List<SalesModel>?> getSales() async {
    String getSalesURL = "https://appruffdeserver.com/staff/driver/sale";

    try {
      String token = await LocalDb.loginDetails();
      final response = await http
          .get(Uri.parse(getSalesURL), headers: {'x-auth-token': token});

      print("Status Code GetSales: ${response.statusCode}");
      print("Response GetSales: ${response.body}");
      if (response.statusCode == 200) {
        final List<SalesModel>? getSales = salesModelFromJson(response.body);
        return getSales!;
      } else {
        print("Error");
      }
    } catch (e) {}

    return null;
  }
}
