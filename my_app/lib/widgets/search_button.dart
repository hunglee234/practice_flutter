import 'package:flutter/material.dart';
import 'custom_search_delegate.dart';

class SearchButton extends StatelessWidget {
  final List<String> items;
  const SearchButton({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        showSearch(context: context, delegate: CustomSearchDelegate(items));
      },
      icon: const Icon(Icons.search),
    );
  }
}
