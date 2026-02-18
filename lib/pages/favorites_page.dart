import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../providers/issues_provider.dart';
import '../widgets/issue_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<IssuesProvider>(
      builder: (context, provider, _) {
        final favoriteIssues = provider.favoriteIssues;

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
                    'FAVORITES',
                    style: GoogleFonts.ibmPlexSansCondensed(
                      color: const Color(0xFFEAAA16),
                      fontSize: wi(36),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),

                  Text(
                    'Saved construction issues',
                    style: TextStyle(
                      color: Colors.white.withOpacity(.4),
                      fontSize: wi(16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  Expanded(
                    child: favoriteIssues.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'NO SAVED ISSUES YET',
                                  style: GoogleFonts.ibmPlexSans(
                                    color: Colors.white,
                                    fontSize: wi(20),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: he(8)),
                                Text(
                                  'Save important construction issues',
                                  style: GoogleFonts.ibmPlexSans(
                                    color: Colors.white60,
                                    fontSize: wi(14),
                                  ),
                                ),
                                Text(
                                  'to access them quickly later',
                                  style: GoogleFonts.ibmPlexSans(
                                    color: Colors.white60,
                                    fontSize: wi(14),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.only(top: he(16)),
                            itemCount: favoriteIssues.length,
                            itemBuilder: (context, index) {
                              return IssueCard(
                                issue: favoriteIssues[index],
                                showRemoveFavorite: true,
                                onRemoveFavorite: () {
                                  provider.toggleFavorite(
                                    favoriteIssues[index].id,
                                  );
                                },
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
