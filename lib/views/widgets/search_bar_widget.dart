import 'package:flutter/material.dart';
import '../../state/map_state.dart';

class SearchBarWidget extends StatelessWidget {
  final MapState mapState;

  const SearchBarWidget({super.key, required this.mapState});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Keep it tight at the top
      children: [
        // The existing Search Box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          margin: const EdgeInsets.only(top: 25, left: 16, right: 16),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 255, 212, 144),
            borderRadius: BorderRadius.circular(30), // Rounded pill shape is more minimal
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Search',
              border: InputBorder.none,
              icon: Icon(Icons.search, color: Colors.grey),
            ),
            onChanged: (value) {
              mapState.searchQuery.value = value;
              mapState.kosList.value = List.from(mapState.kosList.value); 
            },
          ),
        ),
        
        // The Layer Toggles
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: mapState.showThreatAreas,
                builder: (context, showThreats, child) {
                  return FilterChip(
                    label: const Text('Threat Areas', style: TextStyle(fontSize: 12)),
                    selected: showThreats,
                    selectedColor: Colors.red.withValues(alpha: 0.2),
                    onSelected: (val) => mapState.showThreatAreas.value = val,
                  );
                }
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<bool>(
                valueListenable: mapState.showSafePaths,
                builder: (context, showPaths, child) {
                  return FilterChip(
                    label: const Text('Safe Paths', style: TextStyle(fontSize: 12)),
                    selected: showPaths,
                    selectedColor: Colors.blue.withValues(alpha: 0.2),
                    onSelected: (val) => mapState.showSafePaths.value = val,
                  );
                }
              ),
            ],
          ),
        ),
      ],
    );
  }
}