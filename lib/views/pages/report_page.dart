import 'package:flutter/material.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  String selectedCategory = '';

  final TextEditingController locationController = TextEditingController();
  final TextEditingController explanationController = TextEditingController();

  final Color bgColor = const Color.fromARGB(255, 255, 212, 145);
  final Color textColor = const Color.fromARGB(255, 187, 120, 17);
  final Color hintColor = Colors.black38;

  @override
  void dispose() {
    locationController.dispose();
    explanationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Report',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionLabel('Location'),
            const SizedBox(height: 8),
            buildLocationField(),
            const SizedBox(height: 24),

            buildSectionLabel('Categories'),
            const SizedBox(height: 12),
            buildCategories(),
            const SizedBox(height: 24),

            buildSectionLabel('Explanation'),
            const SizedBox(height: 8),
            _buildExplanationField(),
            const SizedBox(height: 24),

            buildSectionLabel('Upload Evidence (Optional)'),
            const SizedBox(height: 8),
            buildUploadBox(),
            const SizedBox(height: 40), // Bottom padding
          ],
        ),
      ),
    );
  }
  Widget buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: textColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
  Widget buildLocationField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: locationController,
        decoration: InputDecoration(
          hintText: 'Search or choose location',
          hintStyle: TextStyle(color: hintColor, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: textColor),
          suffixIcon: Icon(Icons.location_on_outlined, color: textColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
  Widget buildCategories() {
    final categories = [
      'Criminalities',
      'Harassment',
      'Demonstration',
      'Infrastructure'
    ];

    return Wrap(
      spacing: 12, // Horizontal space between chips
      runSpacing: 12, // Vertical space between lines
      children: categories.map((category) {
        final isSelected = selectedCategory == category;
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedCategory = category;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? textColor : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Text(
              category,
              style: TextStyle(
                color: textColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildExplanationField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: explanationController,
        maxLines: 5, // Gives it the tall look
        decoration: InputDecoration(
          hintText: 'Describe the incident in detail...',
          hintStyle: TextStyle(color: hintColor, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
  Widget buildUploadBox() {
    return GestureDetector(
      onTap: () {
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circular icon container
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.camera_alt_outlined,
                color: textColor,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tap to upload photos or videos',
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

