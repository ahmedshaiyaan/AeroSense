import 'package:flutter/material.dart';
import 'package:aerosense/services/auth_services.dart';

class RisksPreventionScreen extends StatefulWidget {
  const RisksPreventionScreen({Key? key}) : super(key: key);

  @override
  State<RisksPreventionScreen> createState() => _RisksPreventionScreenState();
}

class _RisksPreventionScreenState extends State<RisksPreventionScreen> {
  List<dynamic> _items = [];
  List<dynamic> _risks = [];
  List<dynamic> _preventions = [];
  List<int> _savedIds = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRisks();
  }

  Future<void> _loadRisks() async {
    final risks = await AuthService.getRisks();
    final saved = await AuthService.getSavedRisks();

    setState(() {
      _items = risks;
      _savedIds = saved;
      _risks = _items.where((e) => e["type"] == "risk").toList();
      _preventions = _items.where((e) => e["type"] == "prevention").toList();
      _isLoading = false;
    });
  }

  Future<void> _toggleSave(int id) async {
    if (_savedIds.contains(id)) {
      await AuthService.unsaveRisk(id);
      _savedIds.remove(id);
    } else {
      await AuthService.saveRisk(id);
      _savedIds.add(id);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            const Center(
              child: Text(
                "Risks and Preventions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                "Learn what increases COPD risk and how to prevent it early.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
            ),

            const SizedBox(height: 24),

            if (_isLoading) const Center(child: CircularProgressIndicator()),

            if (_isLoading) const Center(child: CircularProgressIndicator()),

            if (!_isLoading) ...[
              /// =======================
              /// RISK FACTORS
              /// =======================
              const Text(
                "1. Risk Factors",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              ..._risks.map(
                (item) => ExpandableInfoCard(
                  id: item["id"],
                  icon: Icons.smoking_rooms,
                  title: item["title"],
                  description: item["description"],
                  isSaved: _savedIds.contains(item["id"]),
                  onSaveToggle: () => _toggleSave(item["id"]),
                ),
              ),

              const SizedBox(height: 28),

              /// =======================
              /// PREVENTION TIPS
              /// =======================
              const Text(
                "2. Prevention Tips",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              ..._preventions.map(
                (item) => ExpandableInfoCard(
                  id: item["id"],
                  icon: Icons.air,
                  title: item["title"],
                  description: item["description"],
                  isSaved: _savedIds.contains(item["id"]),
                  onSaveToggle: () => _toggleSave(item["id"]),
                ),
              ),
            ],

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

/// =======================
/// EXPANDABLE CARD (DESIGN UNCHANGED)
/// =======================

class ExpandableInfoCard extends StatefulWidget {
  final int id;
  final IconData icon;
  final String title;
  final String description;
  final bool isSaved;
  final VoidCallback onSaveToggle;

  const ExpandableInfoCard({
    Key? key,
    required this.id,
    required this.icon,
    required this.title,
    required this.description,
    required this.isSaved,
    required this.onSaveToggle,
  }) : super(key: key);

  @override
  State<ExpandableInfoCard> createState() => _ExpandableInfoCardState();
}

class _ExpandableInfoCardState extends State<ExpandableInfoCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFBFDEF8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            /// LEFT GREY SECTION (UNCHANGED)
            Container(
              width: 60,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F2),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  topRight: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
              ),
              child: Center(child: Icon(widget.icon, size: 22)),
            ),

            /// TEXT SECTION (UNCHANGED)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.description,
                        maxLines: isExpanded ? null : 2,
                        overflow: isExpanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF2C3E50),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// SAVE ICON (LOGIC ADDED, DESIGN SAME)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: IconButton(
                  onPressed: widget.onSaveToggle,
                  icon: Icon(
                    widget.isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: widget.isSaved ? Colors.blue : Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
