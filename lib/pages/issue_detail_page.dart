import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../providers/issues_provider.dart';

class IssueDetailPage extends StatefulWidget {
  final String issueId;

  const IssueDetailPage({Key? key, required this.issueId}) : super(key: key);

  @override
  State<IssueDetailPage> createState() => _IssueDetailPageState();
}

class _IssueDetailPageState extends State<IssueDetailPage> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Color _getPriorityColor(IssuePriority priority) {
    switch (priority) {
      case IssuePriority.high:
        return const Color(0xFFEA3616);
      case IssuePriority.medium:
        return const Color(0xFFEA6016);
      case IssuePriority.low:
        return const Color(0xFF9CEA16);
    }
  }

  void _showNoteDialog(BuildContext context, IssueModel issue) {
    _noteController.text = issue.userNote ?? '';

    showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return CupertinoTheme(
          data: const CupertinoThemeData(brightness: Brightness.dark),
          child: CupertinoAlertDialog(
            title: const Text(
              'NOTES',
              style: TextStyle(
                color: Color(0xFFFFB74D),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            content: Column(
              children: [
                const SizedBox(height: 8),
                const Text(
                  'Write a note',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D3D3D),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CupertinoTextField(
                    controller: _noteController,
                    maxLines: 5,
                    keyboardType: TextInputType.text,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    placeholder: 'Write a note',
                    placeholderStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                    decoration: const BoxDecoration(),
                    padding: const EdgeInsets.all(12),
                  ),
                ),
              ],
            ),
            actions: [
              CupertinoDialogAction(
                child: const Text('Cancel'),
                onPressed: () {
                  Navigator.pop(context);
                  _noteController.clear();
                },
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                child: const Text(
                  'Save',
                  style: TextStyle(
                    color: Color(0xFFFFB74D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Provider.of<IssuesProvider>(
                    context,
                    listen: false,
                  ).updateNote(widget.issueId, _noteController.text);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<IssuesProvider>(
      builder: (context, provider, _) {
        final issue = provider.getIssueById(widget.issueId);

        if (issue == null) {
          return Scaffold(
            backgroundColor: const Color(0xFF3B3B3B),
            body: const Center(
              child: Text(
                'Issue not found',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFF3B3B3B),
          body: Stack(
            children: [
              // Main Content
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      padding: EdgeInsets.only(
                        top: he(60),
                        left: wi(16),
                        right: wi(16),
                        bottom: he(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Back Button & Priority Indicator
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () => GoRouter.of(context).pop(),
                                child: RotatedBox(
                                  quarterTurns: 2,
                                  child: Image.asset(
                                    'assets/arrow.png',

                                    width: wi(24),
                                    height: he(24),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: he(44)),
                          // Title
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      issue.title.toUpperCase(),
                                      style: GoogleFonts.ibmPlexSans(
                                        color: Colors.white,
                                        fontSize: wi(20),
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                      ),
                                    ),
                                    SizedBox(height: he(8)),
                                    // Stage
                                    Text(
                                      issue.stage.displayName.toUpperCase(),
                                      style: GoogleFonts.ibmPlexSans(
                                        color: Colors.white60,
                                        fontSize: wi(14),
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: wi(16)),
                              Container(
                                width: wi(28),
                                height: wi(28),
                                decoration: BoxDecoration(
                                  color: _getPriorityColor(issue.priority),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: he(16)),
                          Divider(
                            height: 0,
                            color: Colors.white.withOpacity(.08),
                          ),
                          SizedBox(height: he(16)),
                          // Description
                          Text(
                            issue.description,
                            style: GoogleFonts.ibmPlexSans(
                              color: Colors.white,
                              fontSize: wi(12),
                              fontWeight: FontWeight.w500,
                              fontStyle: FontStyle.italic,
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: he(24)),
                        ],
                      ),
                    ),
                  ),
                  // Content Sections
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: wi(0)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSection(
                            'WHAT WENT WRONG',
                            issue.whatWentWrong,
                            true,
                          ),
                          _buildSection(
                            'WHY IT HAPPENS',
                            issue.whyItHappens,
                            false,
                            points: issue.whyItHappensPoints,
                          ),
                          _buildSection(
                            'CONSEQUENCES',
                            issue.consequences,
                            true,
                            points: issue.consequencesPoints,
                          ),
                          _buildSection(
                            'HOW IT SHOULD BE DONE',
                            issue.howItShouldBeDone,
                            false,
                          ),
                          _buildSection(
                            'HOW TO FIX',
                            issue.howToFix,
                            true,
                            points: issue.howToFixPoints,
                          ),
                          _buildSection(
                            'COST / IMPACT',
                            issue.costImpact,
                            false,
                          ),
                          _buildSection('PRO TIPS', issue.proTips, true),
                          // Notes Section
                          if (issue.userNote != null &&
                              issue.userNote!.isNotEmpty)
                            _buildNotesSection(issue.userNote!),
                          SizedBox(height: he(100)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Bottom Sheet Button
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.only(
                    right: wi(16),
                    left: wi(16),
                    bottom: MediaQuery.paddingOf(context).bottom,
                    top: he(14),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff2C2C2C),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Provider.of<IssuesProvider>(
                              context,
                              listen: false,
                            ).toggleFavorite(widget.issueId);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: he(16)),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/mark.png',
                                  width: wi(20),
                                  height: wi(20),
                                  color: issue.isFavorite
                                      ? const Color(0xFFEA3216)
                                      : Colors.white,
                                ),

                                SizedBox(width: wi(4)),
                                Text(
                                  issue.isFavorite
                                      ? 'Remove Favorite'
                                      : 'Add to Favorites',
                                  style: GoogleFonts.ibmPlexSans(
                                    color: issue.isFavorite
                                        ? const Color(0xFFEA3216)
                                        : Colors.white,
                                    fontSize: wi(14),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: wi(8)),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _showNoteDialog(context, issue),
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: he(16)),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/edit.png',
                                  width: wi(18),
                                  height: wi(18),
                                  color: Colors.white,
                                ),
                                SizedBox(width: wi(8)),
                                Text(
                                  'Add Note',
                                  style: GoogleFonts.ibmPlexSans(
                                    color: Colors.white,
                                    fontSize: wi(14),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(
    String title,
    String content,
    bool showColor, {
    List<String>? points,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: showColor ? Color(0xff2C2C2C) : Colors.transparent,
      ),
      padding: EdgeInsets.only(
        left: wi(20),
        right: wi(20),
        top: he(24),
        bottom: he(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.ibmPlexSans(
              color: const Color(0xFFEAAA16),
              fontSize: wi(16),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: he(16)),
          Divider(color: Colors.white.withOpacity(.08), height: 0),
          SizedBox(height: he(16)),
          if (content != '')
            Text(
              content,
              style: GoogleFonts.ibmPlexSans(
                color: Colors.white,
                fontSize: wi(14),
                height: 1.5,
              ),
            ),

          if (points != null && points.isNotEmpty) ...[
            ...points.map(
              (point) => Padding(
                padding: EdgeInsets.only(bottom: he(8), left: wi(8)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: GoogleFonts.ibmPlexSans(
                        color: Colors.white60,
                        fontSize: wi(14),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        point,
                        style: GoogleFonts.ibmPlexSans(
                          color: Colors.white60,
                          fontSize: wi(14),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNotesSection(String note) {
    return Padding(
      padding: EdgeInsets.only(
        left: wi(20),
        right: wi(20),
        top: he(24),
        bottom: he(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NOTES',
            style: GoogleFonts.ibmPlexSans(
              color: const Color(0xFFEAAA16),
              fontSize: wi(16),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: he(16)),
          Divider(color: Colors.white.withOpacity(.08), height: 0),
          SizedBox(height: he(16)),
          Text(
            note,
            style: GoogleFonts.ibmPlexSans(
              color: Colors.white,
              fontSize: wi(14),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
