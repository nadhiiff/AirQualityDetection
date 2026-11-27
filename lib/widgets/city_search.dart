import 'package:flutter/material.dart';

class CitySearch extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const CitySearch({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: (_) => onSearch(),
      decoration: InputDecoration(
        hintText: 'Search city...',
        prefixIcon: const Icon(Icons.location_on_outlined),
        suffixIcon: IconButton(
          onPressed: onSearch,
          icon: const Icon(Icons.search),
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
