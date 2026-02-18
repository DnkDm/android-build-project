import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../providers/issues_provider.dart';
import '../routers/router_const.dart';

class StagesPage extends StatelessWidget {
  const StagesPage({super.key});

  String _getStageIcon(IssueStage stage) {
    switch (stage) {
      case IssueStage.sitePreparation:
        return 'assets/stage1.png';
      case IssueStage.foundation:
        return 'assets/stage2.png';
      case IssueStage.structure:
        return 'assets/stage3.png';
      case IssueStage.roofAndFacade:
        return 'assets/stage4.png';
      case IssueStage.engineeringSystems:
        return 'assets/stage5.png';
      case IssueStage.interiorWorks:
        return 'assets/stage6.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<IssuesProvider>(
      builder: (context, provider, _) {
        // Подсчитываем количество issues для каждой стадии
        final stageCounts = <IssueStage, int>{};
        for (var stage in IssueStage.values) {
          stageCounts[stage] = provider.allIssues
              .where((issue) => issue.stage == stage)
              .length;
        }

        return Scaffold(
          backgroundColor: const Color(0xFF3B3B3B),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: wi(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: he(24)),
                  Text(
                    'STAGES',
                    style: GoogleFonts.ibmPlexSansCondensed(
                      color: const Color(0xFFEAAA16),
                      fontSize: wi(36),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),

                  Text(
                    'Construction stages & common issues',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.4),
                      fontSize: wi(16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.only(top: he(24), bottom: he(16)),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: wi(8),
                        mainAxisSpacing: he(8),
                        childAspectRatio: 171 / 259,
                      ),
                      itemCount: IssueStage.values.length,
                      itemBuilder: (context, index) {
                        final stage = IssueStage.values[index];
                        final count = stageCounts[stage] ?? 0;
                        return _StageCard(
                          stage: stage,
                          issueCount: count,
                          icon: _getStageIcon(stage),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StageCard extends StatelessWidget {
  final IssueStage stage;
  final int issueCount;
  final String icon;

  const _StageCard({
    required this.stage,
    required this.issueCount,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(
          RouterConst.stageDetail,
          pathParameters: {'stage': stage.name},
        );
      },
      child: Container(
        padding: EdgeInsets.all(wi(20)),
        decoration: BoxDecoration(
          color: const Color(0xFF343434),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              icon,
              color: const Color(0xFFFFB74D),
              width: wi(91),
              height: wi(91),
            ),
            SizedBox(height: he(20)),
            Text(
              stage.displayName.toUpperCase(),
              style: GoogleFonts.ibmPlexSans(
                color: Colors.white,
                fontSize: wi(17),
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
            Spacer(),
            Divider(color: Colors.white.withOpacity(0.08), height: 0),
            SizedBox(height: he(8)),
            Text(
              '$issueCount ISSUES',
              style: GoogleFonts.ibmPlexSans(
                color: Colors.white.withOpacity(.6),
                fontSize: wi(12),
                fontWeight: FontWeight.w500,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: he(18)),
            Container(
              width: double.infinity,
              height: 24,
              padding: EdgeInsets.symmetric(horizontal: wi(16)),
              decoration: BoxDecoration(
                color: const Color(0xFFFFB74D),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'SEE ALL',
                    style: GoogleFonts.ibmPlexSans(
                      color: Colors.white,
                      fontSize: wi(12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: wi(4)),
                  Icon(Icons.arrow_forward, color: Colors.white, size: wi(14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
