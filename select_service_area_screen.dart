import 'package:flutter/material.dart';
import '../widgets/button.dart';
import '../widgets/colors.dart';
import 'confirm_info_screen.dart';


class SelectServiceAreaScreen extends StatelessWidget {
  const SelectServiceAreaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KoreColors.background,
      appBar: AppBar(title: const Text("Select Service Area")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "zip codes",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: KoreColors.border),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Select your zip code",
                    icon: Icon(Icons.search, color: KoreColors.textLight),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage('assets/map_placeholder.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Map Area (Static Mockup)",
                    style: TextStyle(color: KoreColors.textLight),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            KoreButton(
              text: "Next",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ConfirmInfoScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
