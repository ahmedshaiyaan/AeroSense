import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:aerosense/services/auth_services.dart';

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({Key? key}) : super(key: key);

  @override
  State<SavedItemsScreen> createState() =>
      _SavedItemsScreenState();
}

class _SavedItemsScreenState
    extends State<SavedItemsScreen> {

  List<dynamic> _savedItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedItems();
  }

  Future<void> _loadSavedItems() async {
    final savedIds =
        await AuthService.getSavedRisks();

    final allRisks =
        await AuthService.getRisks();

    final filtered = allRisks
        .where((item) =>
            savedIds.contains(item["id"]))
        .toList();

    setState(() {
      _savedItems = filtered;
      _isLoading = false;
    });
  }

  Future<void> _removeSaved(int id) async {
    await AuthService.unsaveRisk(id);

    setState(() {
      _savedItems
          .removeWhere((e) => e["id"] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [

          /// White base
          Container(color: const Color(0xFFFFFFFF)),

          /// SAME blurred circles as Settings
          Positioned(
            top: -120,
            left: -100,
            child: _buildBlurredCircle(size: 300),
          ),
          Positioned(
            top: 150,
            right: -100,
            child: _buildBlurredCircle(size: 240),
          ),
          Positioned(
            bottom: 100,
            left: -80,
            child: _buildBlurredCircle(size: 250),
          ),
          Positioned(
            bottom: -100,
            right: -60,
            child: _buildBlurredCircle(size: 300),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: w * 0.06,
                  vertical: 10),
              child: Column(
                children: [

                  /// HEADER
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF0F1D2E),
                        ),
                        onPressed: () =>
                            Navigator.pop(context),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  const Center(
                    child: Text(
                      "Saved Items",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F1D2E),
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.05),

                  /// LIST
                  Expanded(
                    child: _isLoading
                        ? const Center(
                            child:
                                CircularProgressIndicator(),
                          )
                        : _savedItems.isEmpty
                            ? const Center(
                                child: Text(
                                  "No saved items yet.",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color:
                                        Colors.black54,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                physics:
                                    const BouncingScrollPhysics(),
                                itemCount:
                                    _savedItems.length,
                                itemBuilder:
                                    (context, index) {
                                  final item =
                                      _savedItems[index];

                                  return ExpandableSavedCard(
                                    id: item["id"],
                                    icon: item["type"] ==
                                            "risk"
                                        ? Icons
                                            .smoking_rooms
                                        : Icons.air,
                                    title:
                                        item["title"],
                                    description:
                                        item["description"],
                                    onDelete: () =>
                                        _removeSaved(
                                            item["id"]),
                                  );
                                },
                              ),
                  ),

                  SizedBox(height: h * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// SAME blurred circle widget from Settings
  static Widget _buildBlurredCircle(
      {double size = 260}) {
    return ImageFiltered(
      imageFilter:
          ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: Opacity(
        opacity: 0.45,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Color(0xFF1D85E6),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

/// =======================================
/// RISK CARD STYLE (ONLY CARD STYLE MATCHED)
/// =======================================

class ExpandableSavedCard
    extends StatefulWidget {

  final int id;
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onDelete;

  const ExpandableSavedCard({
    Key? key,
    required this.id,
    required this.icon,
    required this.title,
    required this.description,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<ExpandableSavedCard> createState() =>
      _ExpandableSavedCardState();
}

class _ExpandableSavedCardState
    extends State<ExpandableSavedCard> {

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFBFDEF8),
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [

            /// LEFT GREY SECTION
            Container(
              width: 60,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F2),
                borderRadius:
                    BorderRadius.only(
                  topLeft:
                      Radius.circular(16),
                  bottomLeft:
                      Radius.circular(16),
                  topRight:
                      Radius.circular(14),
                  bottomRight:
                      Radius.circular(14),
                ),
              ),
              child: Center(
                child: Icon(widget.icon,
                    size: 22),
              ),
            ),

            /// TEXT SECTION
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded =
                        !isExpanded;
                  });
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        widget.title,
                        style:
                            const TextStyle(
                          fontSize: 14,
                          fontWeight:
                              FontWeight
                                  .w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.description,
                        maxLines:
                            isExpanded
                                ? null
                                : 2,
                        overflow:
                            isExpanded
                                ? TextOverflow
                                    .visible
                                : TextOverflow
                                    .ellipsis,
                        style:
                            const TextStyle(
                          fontSize: 13,
                          color: Color(
                              0xFF2C3E50),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// DELETE ICON
            Padding(
              padding:
                  const EdgeInsets.symmetric(
                      horizontal: 12),
              child: Center(
                child: IconButton(
                  onPressed:
                      widget.onDelete,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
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