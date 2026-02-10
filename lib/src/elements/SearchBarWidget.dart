import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final Function()? tapCallback;
  final bool readOnly;

  SearchBarWidget({
    Key? key,
    this.tapCallback,
    this.readOnly = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(12),
        hintText: 'Search',
        hintStyle: TextStyle(color: Theme.of(context).focusColor.withValues(alpha: 0.7)),
        prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.secondary),
        // suffixIcon: Icon(Icons.mic_none, color: Theme.of(context).focusColor.withValues(alpha: 0.7)),
        border: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).focusColor.withValues(alpha: 0.2))),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).focusColor.withValues(alpha: 0.5))),
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).focusColor.withValues(alpha: 0.2))),
      ),
      readOnly: readOnly,
      onTap: tapCallback!,
    );
  }
}
