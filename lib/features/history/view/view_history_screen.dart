import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:aerosense/services/auth_services.dart';
import '../../home/view/home_screen.dart';
import '../widgets/report_card.dart';
import 'all_reports_screen.dart';

class ViewHistoryScreen extends StatefulWidget {
  const ViewHistoryScreen({Key? key}) : super(key: key);

  @override
  State<ViewHistoryScreen> createState() => _ViewHistoryScreenState();
}

class _ViewHistoryScreenState extends State<ViewHistoryScreen> {
  final DateTime _today = DateTime.now();

  late DateTime _focusedMonth;
  late DateTime _selectedDay;
  late DateTime _pillStartDate;

  bool isLoading = true;
  bool showAllReports = false;

  List<dynamic> allReports = [];

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime(_today.year, _today.month);
    _selectedDay = _today;
    _pillStartDate = _today;

    fetchHistory();
  }

  Future<void> fetchHistory() async {
    final data = await AuthService.getHistory();

    setState(() {
      allReports = data;
      isLoading = false;
    });
  }

  List<DateTime> get pillDates {
    return List.generate(
      4,
      (index) => _pillStartDate.add(Duration(days: index)),
    );
  }

  List<dynamic> get filteredReports {
    final key = DateFormat('yyyy-MM-dd').format(_selectedDay);
    return allReports.where((r) {
      DateTime parsedDate = DateTime.parse(r["created_at"]);
      String formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      return formattedDate == key;
    }).toList();
  }

  Future<void> _deleteReport(int id) async {
    bool success = await AuthService.deleteReport(id);

    if (success) {
      setState(() {
        allReports.removeWhere((r) => r["id"] == id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER (UNCHANGED)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF10276D),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HomeScreen(),
                            ),
                          );
                        },
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.search, color: Colors.white),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AllReportsScreen(
                                    reports: allReports,
                                    onDelete: _deleteReport,
                                  ),
                                ),
                              );
                            },
                            child: const Icon(
                              Icons.article_outlined,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _focusedMonth,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );

                      if (picked != null) {
                        setState(() {
                          _focusedMonth = DateTime(picked.year, picked.month);
                          _selectedDay = picked;
                          _pillStartDate = picked;
                        });
                      }
                    },
                    child: Text(
                      DateFormat('MMMM, yyyy').format(_focusedMonth),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 132,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final totalWidth = constraints.maxWidth;
                        final pillWidth = 64.0;
                        final itemCount = pillDates.length;

                        final spacing =
                            (totalWidth - (pillWidth * itemCount)) /
                            (itemCount - 1);

                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: itemCount,
                          itemBuilder: (context, index) {
                            final date = pillDates[index];
                            final isSelected = isSameDay(date, _selectedDay);

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedDay = date;
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.only(
                                  right: index == itemCount - 1 ? 0 : spacing,
                                ),
                                width: pillWidth,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFFBFDEF8)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat('d').format(date),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(DateFormat('EEE').format(date)),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// REPORT LIST (NOW SCROLLABLE)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : (showAllReports ? allReports : filteredReports).isEmpty
                    ? const Center(
                        child: Text(
                          "No reports available!",
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      )
                    : ListView.builder(
                        itemCount: showAllReports
                            ? allReports.length
                            : filteredReports.length,
                        itemBuilder: (context, index) {
                          final report = showAllReports
                              ? allReports[index]
                              : filteredReports[index];

                          return ReportCard(
                            key: ValueKey(report["id"]),
                            report: report,
                            onDelete: _deleteReport,
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
