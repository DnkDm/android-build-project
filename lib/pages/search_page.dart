import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../providers/issues_provider.dart';
import '../routers/router_const.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  TextSpan _buildHighlightedText(String text, String query) {
    if (query.isEmpty) {
      return TextSpan(
        text: text,
        style: GoogleFonts.ibmPlexSans(
          color: Colors.white,
          fontSize: wi(16),
          fontWeight: FontWeight.w500,
        ),
      );
    }

    final List<TextSpan> spans = [];
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    int start = 0;

    while (true) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        if (start < text.length) {
          spans.add(
            TextSpan(
              text: text.substring(start),
              style: GoogleFonts.ibmPlexSans(
                color: Colors.white,
                fontSize: wi(16),
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }
        break;
      }

      if (index > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, index),
            style: GoogleFonts.ibmPlexSans(
              color: Colors.white,
              fontSize: wi(16),
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }

      spans.add(
        TextSpan(
          text: text.substring(index, index + query.length),
          style: GoogleFonts.ibmPlexSans(
            color: const Color(0xFFFFB74D),
            fontSize: wi(16),
            fontWeight: FontWeight.w500,
          ),
        ),
      );

      start = index + query.length;
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B3B3B),
      body: SafeArea(
        child: Column(
          children: [
            // Search Results
            Expanded(
              child: Consumer<IssuesProvider>(
                builder: (context, provider, _) {
                  if (_searchQuery.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, size: wi(80), color: Colors.grey),
                          SizedBox(height: he(16)),
                          Text(
                            'Search for construction issues',
                            style: GoogleFonts.ibmPlexSans(
                              color: Colors.grey,
                              fontSize: wi(16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final searchResults = provider.allIssues.where((issue) {
                    final titleMatch = issue.title.toLowerCase().contains(
                      _searchQuery,
                    );
                    return titleMatch;
                  }).toList();

                  if (searchResults.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: wi(80),
                            color: Colors.grey,
                          ),
                          SizedBox(height: he(16)),
                          Text(
                            'No results found',
                            style: GoogleFonts.ibmPlexSans(
                              color: Colors.white,
                              fontSize: wi(18),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: he(8)),
                          Text(
                            'Try different keywords',
                            style: GoogleFonts.ibmPlexSans(
                              color: Colors.grey,
                              fontSize: wi(14),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    separatorBuilder: (context, index) => Divider(
                      color: Colors.white.withOpacity(0.08),
                      thickness: 1,
                      height: he(0),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: wi(16),
                      vertical: he(8),
                    ),
                    itemCount: searchResults.length,
                    itemBuilder: (context, index) {
                      final issue = searchResults[index];
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          GoRouter.of(context).pushNamed(
                            RouterConst.issueDetail,
                            pathParameters: {'id': issue.id},
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: he(12)),
                          padding: EdgeInsets.symmetric(
                            horizontal: wi(16),
                            vertical: he(16),
                          ),

                          child: Row(
                            children: [
                              Expanded(
                                child: RichText(
                                  text: _buildHighlightedText(
                                    '${issue.title} →',
                                    _searchQuery,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Search Bar at Bottom
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: wi(16),
                vertical: he(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: wi(40),
                      width: wi(40),
                      padding: EdgeInsets.symmetric(horizontal: wi(16)),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/search.png',
                            width: wi(20),
                            height: wi(20),
                            color: Colors.white,
                          ),
                          SizedBox(width: wi(12)),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              autofocus: true,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: wi(16),
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: GoogleFonts.ibmPlexSans(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                  fontSize: wi(16),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                border: InputBorder.none,
                              ),
                              onChanged: _onSearchChanged,
                            ),
                          ),
                          if (_searchQuery.isNotEmpty)
                            GestureDetector(
                              onTap: _clearSearch,
                              child: Icon(
                                Icons.clear,
                                color: Colors.grey,
                                size: wi(20),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: wi(12)),
                  GestureDetector(
                    onTap: () => GoRouter.of(context).pop(),
                    child: Container(
                      width: wi(40),
                      height: wi(40),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: wi(24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
