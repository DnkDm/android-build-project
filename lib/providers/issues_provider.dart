import 'package:flutter/foundation.dart';

import '../models/issue_model.dart';
import '../data/issues_data.dart';

class IssuesProvider extends ChangeNotifier {
  List<IssueModel> _issues = [];
  List<IssueModel> _filteredIssues = [];
  String _searchQuery = '';
  String? _selectedStage;

  IssuesProvider() {
    _issues = getIssuesData();
    _filteredIssues = _issues;
  }

  List<IssueModel> get issues => _filteredIssues;
  List<IssueModel> get allIssues => _issues;
  List<IssueModel> get favoriteIssues => _issues.where((i) => i.isFavorite).toList();
  String get searchQuery => _searchQuery;
  String? get selectedStage => _selectedStage;

  // Получить уникальные стадии
  List<IssueStage> get stages {
    return IssueStage.values;
  }

  // Поиск
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
  }

  // Фильтр по стадии
  void setStageFilter(String? stage) {
    _selectedStage = stage;
    _applyFilters();
  }

  // Применить фильтры
  void _applyFilters() {
    _filteredIssues = _issues.where((issue) {
      final matchesSearch = _searchQuery.isEmpty ||
          issue.title.toLowerCase().contains(_searchQuery) ||
          issue.description.toLowerCase().contains(_searchQuery) ||
          issue.stage.displayName.toLowerCase().contains(_searchQuery);

      final matchesStage = _selectedStage == null || issue.stage.displayName == _selectedStage;

      return matchesSearch && matchesStage;
    }).toList();

    notifyListeners();
  }

  // Переключить избранное
  void toggleFavorite(String issueId) {
    final index = _issues.indexWhere((i) => i.id == issueId);
    if (index != -1) {
      _issues[index] = _issues[index].copyWith(
        isFavorite: !_issues[index].isFavorite,
      );
      _applyFilters();
    }
  }

  // Получить проблему по ID
  IssueModel? getIssueById(String id) {
    try {
      return _issues.firstWhere((i) => i.id == id);
    } catch (e) {
      return null;
    }
  }

  // Очистить фильтры
  void clearFilters() {
    _searchQuery = '';
    _selectedStage = null;
    _filteredIssues = _issues;
    notifyListeners();
  }

  // Добавить или обновить заметку к issue
  void updateNote(String issueId, String note) {
    final index = _issues.indexWhere((i) => i.id == issueId);
    if (index != -1) {
      _issues[index] = _issues[index].copyWith(
        userNote: note.isEmpty ? null : note,
      );
      _applyFilters();
    }
  }
}
