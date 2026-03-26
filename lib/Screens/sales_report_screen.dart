import 'package:dinexo/Models/SalesGraphModel.dart';
import 'package:dinexo/Models/SalesModel.dart';
import 'package:dinexo/Screens/detailed_sales_screen.dart';
import 'package:dinexo/Services/SalesService.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/gestures.dart';
import 'package:fl_chart/fl_chart.dart';

class SalesReport extends StatefulWidget {
  static const String screen_name = "sales_report_screen";

  @override
  _SalesReportState createState() => _SalesReportState();
}

class _SalesReportState extends State<SalesReport> {
  bool _loading = true;
  List<SalesModel> _sales = [];
  List<SalesGraphModel> graph = [];

  @override
  void initState() {
    fetchSales();
    super.initState();
  }

  fetchSales() async {
    await SalesService.getSalesGraph().then((value) {
      graph = value;
    });
    await SalesService.getSales().then((value) {
      _sales = value!;
      setState(() {
        _loading = false;
      });
    });
  }

  final Color barBackgroundColor = Colors.white;
  final Duration animDuration = const Duration(milliseconds: 250);

  int touchedIndex = -1;

  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 8.0.h,
        title: Text(
          "Sales Report",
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
      body: _loading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Container(
              height: 92.0.h - MediaQuery.of(context).padding.top,
              color: Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 1.0.h,
                    ),
                    Container(
                      height: 9.0.h,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(
                          horizontal: 5.0.w, vertical: 1.0.h),
                      decoration: BoxDecoration(
                          color: Kolors.Kgreen,
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 5.0.w),
                            child: Text(
                              "Today",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 5.0.w),
                            child: Row(
                              children: [
                                Text(
                                  "${ConstantText.rssymbol} ${_sales[0].amount}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.0),
                                ),
                                SizedBox(
                                  width: 1.0.w,
                                ),
                                Text(
                                  "(${_sales[0].count} Sales)",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 9.0),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 1.0.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.only(left: 5.0.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Statistic",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.0),
                              ),
                              SizedBox(
                                width: 3.0.w,
                              ),
                              Icon(
                                Icons.arrow_upward,
                                color: Kolors.Kcyan,
                                size: 14.0,
                              ),
                              Text(
                                "18%",
                                style: TextStyle(
                                    color: Kolors.Kcyan,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11.0),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 5.0.w),
                          child: OutlinedButton(
                            onPressed: null,
                            child: Text(
                              "Weekly",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0),
                            ),
                          ),
                        )
                      ],
                    ),
                    // SizedBox(
                    //   height: 1.0.h,
                    // ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 5.0.w, right: 2.0.w),
                          child: Row(
                            children: [
                              Icon(
                                Icons.circle,
                                color: Kolors.Kcyan,
                                size: 14.0,
                              ),
                              SizedBox(
                                width: 1.0.w,
                              ),
                              Text(
                                "Online",
                                style: TextStyle(
                                    color: Colors.grey.shade400,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11.0),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              color: Kolors.Kgreen,
                              size: 14.0,
                            ),
                            SizedBox(
                              width: 1.0.w,
                            ),
                            Text(
                              "Cash",
                              style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 1.0.h,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 5.0.w, vertical: 1.0.h),
                      height: 35.0.h,
                      child: BarChart(
                        mainBarData(),
                        swapAnimationDuration: animDuration,
                      ),
                    ),
                    SizedBox(
                      height: 1.0.h,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 8.0.h,
                          width: 44.0.w,
                          margin: EdgeInsets.only(left: 5.0.w, top: 1.0.h),
                          decoration: BoxDecoration(
                              color: Kolors.Kcyan.withOpacity(0.4),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 5.0.w),
                                child: Text(
                                  "Online",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11.0),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(right: 5.0.w),
                                child: Row(
                                  children: [
                                    Text(
                                      "${ConstantText.rssymbol} 980.00",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.0),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: 2.0.w),
                        Container(
                          height: 8.0.h,
                          width: 44.0.w,
                          margin: EdgeInsets.only(right: 5.0.w, top: 1.0.h),
                          decoration: BoxDecoration(
                              color: Kolors.Kcyan.withOpacity(0.4),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 5.0.w),
                                child: Text(
                                  "Cash",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11.0),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(right: 5.0.w),
                                child: Row(
                                  children: [
                                    Text(
                                      "\$980.00",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.0),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 2.0.h,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.0.w),
                      height: 14.0.h,
                      width: double.infinity,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _sales.length - 1,
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DetailedOrdersScreen(
                                          salesOrders:
                                              _sales[index + 1].orders!,
                                        )),
                              );
                            },
                            child: getContainer(
                              cellAmount: _sales[index + 1].amount.toString(),
                              cellMonth: _sales[index + 1].name,
                              cellSales: _sales[index + 1].count.toString(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y,
    double y2, {
    bool isTouched = false,
    Color barColorLeft = Kolors.Kcyan,
    Color barColorRight = Kolors.Kgreen,
    Color barColor = Colors.white,
    double width = 8,
    List<int> showTooltips = const [],
  }) {
    return BarChartGroupData(
      barsSpace: 1.2.w,
      x: x,
      barRods: [
        BarChartRodData(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          toY: isTouched ? y + 1 : y,
          color: isTouched ? Colors.yellow : barColorLeft,
          width: width,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 20,
            color: barBackgroundColor,
          ),
        ),
        BarChartRodData(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          toY: isTouched ? y2 + 1 : y2,
          color: isTouched ? Colors.yellow : barColorRight,
          width: width,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 20,
            color: barBackgroundColor,
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups(List<SalesGraphModel> _sales) =>
      List.generate(7, (i) {
        switch (i) {
          case 0:
            for (var j in _sales) {
              if (j.day == "Monday") {
                return makeGroupData(
                    0, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(0, 0, 0, isTouched: i == touchedIndex);
          case 1:
            for (var j in _sales) {
              if (j.day == "Tuesday") {
                return makeGroupData(
                    1, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(1, 0, 0, isTouched: i == touchedIndex);
          case 2:
            for (var j in _sales) {
              if (j.day == "Wednesday") {
                return makeGroupData(
                    2, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(2, 0, 0, isTouched: i == touchedIndex);
          case 3:
            for (var j in _sales) {
              if (j.day == "Thursday") {
                return makeGroupData(
                    3, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(3, 0, 0, isTouched: i == touchedIndex);
          case 4:
            for (var j in _sales) {
              if (j.day == "Friday") {
                return makeGroupData(
                    4, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(4, 0, 0, isTouched: i == touchedIndex);
          case 5:
            for (var j in _sales) {
              if (j.day == "Saturday") {
                return makeGroupData(
                    5, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(5, 0, 0, isTouched: i == touchedIndex);
          case 6:
            for (var j in _sales) {
              if (j.day == "Sunday") {
                return makeGroupData(
                    6, j.onlineSale!.toDouble(), j.cash!.toDouble(),
                    isTouched: i == touchedIndex);
              }
            }
            return makeGroupData(6, 0, 0, isTouched: i == touchedIndex);
          default:
            print('Error');
            return throw Error();
        }
      });

  BarChartData mainBarData() {
    return BarChartData(
      groupsSpace: 20,
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            String weekDay;
            switch (group.x.toInt()) {
              case 0:
                weekDay = 'Monday';
                break;
              case 1:
                weekDay = 'Tuesday';
                break;
              case 2:
                weekDay = 'Wednesday';
                break;
              case 3:
                weekDay = 'Thursday';
                break;
              case 4:
                weekDay = 'Friday';
                break;
              case 5:
                weekDay = 'Saturday';
                break;
              case 6:
                weekDay = 'Sunday';
                break;
              default:
                throw Error();
            }
            return BarTooltipItem(
              weekDay + '\n',
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15.0,
              ),
            );
          },
        ),
        touchCallback:
            (FlTouchEvent event, BarTouchResponse? barTouchResponse) {
          setState(() {
            if (barTouchResponse?.spot != null &&
                event is! PointerUpEvent &&
                event is! PointerExitEvent) {
              touchedIndex = barTouchResponse!.spot!.touchedBarGroupIndex;
            } else {
              touchedIndex = -1;
            }
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            // interval: 8.0,
            getTitlesWidget: (double value, TitleMeta meta) {
              switch (value.toInt()) {
                case 0:
                  return const Text('M');
                case 1:
                  return const Text('T');
                case 2:
                  return const Text('W');
                case 3:
                  return const Text('T');
                case 4:
                  return const Text('F');
                case 5:
                  return const Text('S');
                case 6:
                  return const Text('S');
                default:
                  return const Text('');
              }
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            // interval: 10.0,
            reservedSize: 32,
            getTitlesWidget: (double value, TitleMeta meta) {
              if (value == 0) {
                return const Text('0');
              } else if (value == 5) {
                return const Text('5');
              } else if (value == 10) {
                return const Text('10');
              } else if (value == 15) {
                return const Text('15');
              } else if (value == 20) {
                return const Text('20');
              } else {
                return const Text('');
              }
            },
          ),
        ),
      ),
      borderData: FlBorderData(
        show: false,
      ),
      barGroups: showingGroups(graph), // Replace with your implementation
    );
  }

  Future<dynamic> refreshState() async {
    setState(() {});
    await Future<dynamic>.delayed(
        animDuration + const Duration(milliseconds: 50));
    if (isPlaying) {
      await refreshState();
    }
  }
}

class getContainer extends StatelessWidget {
  final cellMonth;
  final cellAmount;
  final cellSales;
  getContainer({this.cellAmount, this.cellMonth, this.cellSales});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 1.0.w),
      width: 44.0.w,
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 1.0.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.0.w),
            child: Text(
              cellMonth,
              style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 12.0,
                  fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 2.5.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.0.w),
            child: Text(
              "${ConstantText.rssymbol}" + cellAmount,
              style: TextStyle(
                  color: Kolors.Kgreen,
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 1.0.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.0.w),
            child: Text(
              cellSales + " Sales",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
