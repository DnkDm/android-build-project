import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../routers/router_const.dart';

class IssueCard extends StatelessWidget {
  final IssueModel issue;
  final bool showRemoveFavorite;
  final VoidCallback? onRemoveFavorite;

  const IssueCard({
    super.key,
    required this.issue,
    this.showRemoveFavorite = false,
    this.onRemoveFavorite,
  });

  Color _getPriorityColor() {
    switch (issue.priority) {
      case IssuePriority.high:
        return const Color(0xFFEA3616);
      case IssuePriority.medium:
        return const Color(0xFFEA6016);
      case IssuePriority.low:
        return const Color(0xFF9CEA16);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(
          context,
        ).pushNamed(RouterConst.issueDetail, pathParameters: {'id': issue.id});
      },
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: he(8)),
            padding: EdgeInsets.only(
              left: wi(20),
              right: wi(20),
              top: he(20),
              bottom: he(20),
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF343434),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: wi(32)),
                        child: IntrinsicWidth(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                issue.title,
                                style: GoogleFonts.ibmPlexSans(
                                  color: Colors.white,
                                  fontSize: wi(18),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Divider(
                                color: Colors.white.withOpacity(.08),
                                thickness: 1,
                                height: he(16),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: he(8)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'STAGE',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: wi(10),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: he(2)),
                                Text(
                                  issue.stage.displayName.toUpperCase(),
                                  style: GoogleFonts.ibmPlexSans(
                                    color: Colors.white70,
                                    fontSize: wi(12),

                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'SEE ALL',
                                style: GoogleFonts.ibmPlexSans(
                                  color: const Color(0xFFEAAA16),
                                  fontSize: wi(12),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: wi(4)),
                              Icon(
                                Icons.arrow_forward,
                                color: const Color(0xFFFFB74D),
                                size: wi(14),
                              ),
                            ],
                          ),
                        ],
                      ),

                      if (showRemoveFavorite) ...[
                        SizedBox(height: he(12)),
                        GestureDetector(
                          onTap: onRemoveFavorite,
                          child: Container(
                            height: 42,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0xff3B3B3B),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/mark.png',
                                  width: wi(16),
                                  height: wi(16),
                                  color: Color(0xffEA3216),
                                ),
                                SizedBox(width: wi(8)),
                                Text(
                                  'Remove Favorite',
                                  style: TextStyle(
                                    color: const Color(0xFFEA3216),
                                    fontSize: wi(15),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: wi(31),
              height: wi(31),
              decoration: BoxDecoration(
                color: Color(0xff3B3B3B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Container(
                  width: wi(15),
                  height: wi(15),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(),

                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
