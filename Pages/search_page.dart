import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String? hoveredLabel;

  @override
  Widget build(BuildContext context) {
    const Color bgBeige = Color(0xFFFFFDF9);
    const Color coral = Color(0xFFFD5D69);
    const Color pink = Color(0xFFFFC5C8);
    const Color darkText = Color(0xFF3E2823);

    return Scaffold(
      backgroundColor: bgBeige,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: const TextStyle(color: coral, fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: coral),
                  filled: true,
                  fillColor: pink,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Recommended Recipes',
                style: TextStyle(
                  color: darkText,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _recipeChip('Ceviche'),
                  _recipeChip('Hamburger'),
                  _recipeChip('Egg Rolls'),
                  _recipeChip('Wraps'),
                  _recipeChip('Cheesecake'),
                  _recipeChip('Tomato Soup'),
                  _recipeChip('Parfait'),
                  _recipeChip('Vegan'),
                  _recipeChip('Baked Salmon'),
                ],
              ),
              const SizedBox(height: 50),
              Center(
                child: SizedBox(
                  width: 207,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: coral,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Search',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recipeChip(String label) {
    bool isHovered = hoveredLabel == label;

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredLabel = label),
      onExit: (_) => setState(() => hoveredLabel = null),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isHovered ? const Color(0xFFFD5D69) : const Color(0xFFFFC5C8),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isHovered ? Colors.white : const Color(0xFFEB878D),
            fontSize: 15,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}