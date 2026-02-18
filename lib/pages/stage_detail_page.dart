import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../providers/issues_provider.dart';
import '../widgets/issue_card.dart';

class StageDetailPage extends StatelessWidget {
  final String stageName;

  const StageDetailPage({Key? key, required this.stageName}) : super(key: key);

  IssueStage? _getStageFromName(String name) {
    try {
      return IssueStage.values.firstWhere((s) => s.name == name);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stage = _getStageFromName(stageName);

    if (stage == null) {
      return Scaffold(
        backgroundColor: const Color(0xFF2B2B2B),
        body: const Center(
          child: Text('Stage not found', style: TextStyle(color: Colors.white)),
        ),
      );
    }

    return Consumer<IssuesProvider>(
      builder: (context, provider, _) {
        final stageIssues = provider.allIssues
            .where((issue) => issue.stage == stage)
            .toList();

        return Scaffold(
          backgroundColor: const Color(0xFF3B3B3B),
          body: SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: wi(16),
                    vertical: he(16),
                  ),
                  child: Row(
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
                      SizedBox(width: wi(8)),
                      Expanded(
                        child: Text(
                          stage.displayName.toUpperCase(),
                          style: GoogleFonts.ibmPlexSans(
                            color: Colors.white,
                            fontSize: wi(20),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Issues List
                Expanded(
                  child: stageIssues.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: wi(60),
                                color: Colors.grey,
                              ),
                              SizedBox(height: he(16)),
                              Text(
                                'No issues found',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: wi(16),
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: wi(16)),
                          itemCount: stageIssues.length,
                          itemBuilder: (context, index) {
                            return IssueCard(issue: stageIssues[index]);
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
