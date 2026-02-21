import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../view/report_detail_screen.dart';

class ReportCard extends StatefulWidget {
  final dynamic report;
  final Function(int) onDelete;

  const ReportCard({
    super.key,
    required this.report,
    required this.onDelete,
  });

  @override
  State<ReportCard> createState() =>
      _ReportCardState();
}

class _ReportCardState
    extends State<ReportCard>
    with TickerProviderStateMixin {

  bool _isVisible = true;

  void _handleDelete() async {
    setState(() {
      _isVisible = false;
    });

    await Future.delayed(
        const Duration(milliseconds: 300));

    widget.onDelete(widget.report["id"]);
  }

  @override
Widget build(BuildContext context) {
  DateTime parsedDate =
      DateTime.parse(widget.report["created_at"]);
  String formattedDate =
      DateFormat('yyyy-MM-dd').format(parsedDate);

  return AnimatedSize(
    duration: const Duration(milliseconds: 300),
    child: _isVisible
        ? Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFBFDEF8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                      Icons.insert_drive_file_outlined),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ReportDetailScreen(
                                  report: widget.report),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "COPD Report (${widget.report["prediction_label"]})",
                          style: const TextStyle(
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formattedDate,
                          style: const TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == "delete") {
                      _handleDelete();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: "delete",
                      child: Row(
                        children: [
                          Icon(
                              Icons.delete_outline,
                              color: Colors.red),
                          SizedBox(width: 8),
                          Text(
                            "Delete",
                            style: TextStyle(
                                color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        : const SizedBox(),
  );
}
    }
