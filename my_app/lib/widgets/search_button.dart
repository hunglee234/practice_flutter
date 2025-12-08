import 'package:flutter/material.dart';
import 'custom_search_delegate.dart';

class SearchButton extends StatelessWidget {
  final List<String> items;
  const SearchButton({Key? key, required this.items}) : super(key: key);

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
