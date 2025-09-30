import 'package:flutter/material.dart';

class InfiniteScrollController extends ScrollController {
  Function(int page) onLoadMore;
  int page;

  InfiniteScrollController({this.page = 1, required this.onLoadMore}) {
    addListener(_scrollListener);
  }

  void _scrollListener() {
    if (hasClients && position.pixels >= position.maxScrollExtent - 100) {
      onLoadMore(page);
    }
  }

  void incrementPage() {
    page += 1;
  }

  void reset() {
    page = 1;
  }

  @override
  void dispose() {
    removeListener(_scrollListener);
    super.dispose();
  }
}
