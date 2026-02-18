import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../helpers/size_config.dart';
import '../models/issue_model.dart';
import '../providers/issues_provider.dart';
import '../widgets/issue_card.dart';

class ErrorsPage extends StatefulWidget {
  const ErrorsPage({super.key});

  @override
  State<ErrorsPage> createState() => _ErrorsPageState();
}

class _ErrorsPageState extends State<ErrorsPage> {
  IssueStage? _selectedStage;
  IssuePriority? _selectedPriority;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B3B3B),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildFilters(),
            Expanded(child: _buildIssuesList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(wi(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ERRORS',
            style: GoogleFonts.ibmPlexSansCondensed(
              color: const Color(0xFFEAAA16),
              fontSize: wi(36),
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            'Construction failures & defects',
            style: GoogleFonts.ibmPlexSans(
              color: Colors.white54,
              fontSize: wi(16),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF424242)),
      padding: EdgeInsets.symmetric(horizontal: wi(16), vertical: he(16)),
      child: Row(
        children: [
          Expanded(child: _buildStageFilter()),
          SizedBox(width: wi(8)),
          Expanded(child: _buildPriorityFilter()),
        ],
      ),
    );
  }

  Widget _buildStageFilter() {
    return Container(
      height: 36,
      padding: EdgeInsets.symmetric(horizontal: wi(14)),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(100),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<IssueStage?>(
          value: _selectedStage,
          isExpanded: true,
          padding: EdgeInsets.zero,
          borderRadius: BorderRadius.circular(8),
          dropdownColor: const Color(0xFF515151),

          icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
          hint: Text(
            'Stage',
            style: GoogleFonts.ibmPlexSans(
              color: Colors.white70,
              fontSize: wi(14),
            ),
          ),
          items: [
            DropdownMenuItem<IssueStage?>(
              value: null,
              child: Text(
                'Stage',
                style: GoogleFonts.ibmPlexSans(
                  color: Colors.white70,
                  fontSize: wi(12),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ...IssueStage.values.map((stage) {
              return DropdownMenuItem<IssueStage?>(
                value: stage,
                child: Text(
                  stage.displayName,
                  style: GoogleFonts.ibmPlexSans(
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                    fontSize: wi(12),
                    height: 1.2,
                  ),
                ),
              );
            }).toList(),
          ],
          onChanged: (value) {
            setState(() {
              _selectedStage = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildPriorityFilter() {
    return Container(
      height: 36,
      padding: EdgeInsets.symmetric(horizontal: wi(16)),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(100),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<IssuePriority?>(
          value: _selectedPriority,
          isExpanded: true,
          padding: EdgeInsets.zero,
          borderRadius: BorderRadius.circular(8),
          dropdownColor: const Color(0xFF515151),

          icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
          hint: Text(
            'Risk',
            style: GoogleFonts.ibmPlexSans(
              color: Colors.white70,
              fontSize: wi(14),
            ),
          ),
          items: [
            DropdownMenuItem<IssuePriority?>(
              value: null,
              child: Text(
                'Risk',
                style: GoogleFonts.ibmPlexSans(
                  color: Colors.white70,
                  fontSize: wi(12),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ...IssuePriority.values.map((priority) {
              return DropdownMenuItem<IssuePriority?>(
                value: priority,

                child: Text(
                  priority.displayName,
                  style: GoogleFonts.ibmPlexSans(
                    color: Colors.white70,
                    fontSize: wi(12),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ],
          onChanged: (value) {
            setState(() {
              _selectedPriority = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildIssuesList() {
    return Consumer<IssuesProvider>(
      builder: (context, provider, _) {
        // Фильтрация проблем
        var filteredIssues = provider.allIssues;

        if (_selectedStage != null) {
          filteredIssues = filteredIssues
              .where((issue) => issue.stage == _selectedStage)
              .toList();
        }

        if (_selectedPriority != null) {
          filteredIssues = filteredIssues
              .where((issue) => issue.priority == _selectedPriority)
              .toList();
        }

        if (filteredIssues.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 100, color: Colors.white54),
                SizedBox(height: he(20)),
                Text(
                  'Нет проблем',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: he(10)),
                Text(
                  'Нет проблем для выбранных фильтров',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(wi(20)),
          itemCount: filteredIssues.length,
          itemBuilder: (context, index) {
            final issue = filteredIssues[index];
            return IssueCard(issue: issue);
          },
        );
      },
    );
  }
}
