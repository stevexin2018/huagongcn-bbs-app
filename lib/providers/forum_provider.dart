import 'package:flutter/material.dart';
import '../models/discussion.dart';
import '../models/tag.dart';
import '../api/api_service.dart';

class ForumProvider extends ChangeNotifier {
  final ApiService _apiService;
  static const _pageSize = 20;
  int _offset = 0, _generation = 0;
  bool _hasMore = true, _failedRefresh = false;
  bool get hasMore => _hasMore;
  Future<void> retryOrLoadMore() => fetchDiscussions(refresh: _failedRefresh);

  List<Discussion> _discussions = [];
  List<Tag> _tags = [];
  bool _isLoading = false;
  String? _selectedTagSlug;
  String? _errorMessage;

  List<Discussion> get discussions => _discussions;
  List<Tag> get tags => _tags;
  bool get isLoading => _isLoading;
  String? get selectedTagSlug => _selectedTagSlug;
  String? get errorMessage => _errorMessage;

  ForumProvider({ApiService? apiService, bool initialize = true}) : _apiService = apiService ?? ApiService() {
    if (initialize) init();
  }

  Future<void> init() async {
    await fetchTags();
    await fetchDiscussions();
  }

  Future<void> fetchTags() async {
    try {
      _tags = await _apiService.getTags();
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
    }
  }

  Future<void> fetchDiscussions({bool refresh = false}) async {
    if (!refresh && (_isLoading || !_hasMore)) return;
    final generation = refresh ? ++_generation : _generation;
    final offset = refresh ? 0 : _offset;
    _isLoading = true;
    _failedRefresh = false;
    _errorMessage = null;
    notifyListeners();

    try {
      final page = await _apiService.getDiscussions(
        offset: offset,
        limit: _pageSize,
        tagSlug: _selectedTagSlug,
      );
      if (generation != _generation) return;
      final previous = refresh ? <Discussion>[] : _discussions;
      final seen = previous.map((d) => d.id).toSet();
      _discussions = [...previous, ...page.where((d) => seen.add(d.id))];
      _offset = offset + page.length;
      _hasMore = page.length == _pageSize;
    } catch (e) {
      if (generation != _generation) return;
      _failedRefresh = refresh;
      _errorMessage = '加载失败: $e';
    } finally {
      if (generation == _generation) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  void selectTag(String? tagSlug) {
    if (_selectedTagSlug == tagSlug) return;
    _selectedTagSlug = tagSlug;
    _discussions = []; _offset = 0; _hasMore = true;
    fetchDiscussions(refresh: true);
  }
}
