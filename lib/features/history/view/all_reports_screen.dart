import 'package:flutter/material.dart';
import '../widgets/report_card.dart';

class AllReportsScreen extends StatefulWidget {
  final List<dynamic> reports;
  final Function(int) onDelete;

  const AllReportsScreen({
    super.key,
    required this.reports,
    required this.onDelete,
  });

  @override
  State<AllReportsScreen> createState() =>
      _AllReportsScreenState();
}

class _AllReportsScreenState
    extends State<AllReportsScreen> {

  late List<dynamic> reports;

  @override
  void initState() {
    super.initState();
    reports = List.from(widget.reports);
  }

  void _handleDelete(int id) {
    widget.onDelete(id);

    setState(() {
      reports.removeWhere((r) => r["id"] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// Minimal AppBar (NO TITLE)
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme:
            const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            /// Centered Heading in Body
            const Center(
              child: Text(
                "All Reports",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// Scrollable Report List
            Expanded(
              child: reports.isEmpty
                  ? const Center(
                      child: Text(
                        "No reports available!",
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              Colors.black54,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount:
                          reports.length,
                      itemBuilder:
                          (context, index) {
                        final report =
                            reports[index];

                        return ReportCard(
                          key: ValueKey(
                              report["id"]),
                          report: report,
                          onDelete:
                              _handleDelete,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
