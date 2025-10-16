import 'package:flutter/material.dart';
import 'package:task01/screens/verify_information_screen.dart';
import '../widgets/button.dart';
import '../widgets/colors.dart';
import '../widgets/dropdown.dart';
import '../widgets/textfield.dart';
import '../widgets/upload_card.dart';

class YourInformationScreen extends StatelessWidget {
  const YourInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KoreColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Information",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 8),

            Text(
              "We need to collect your personal business information.",
              style: TextStyle(
                color: KoreColors.textLight,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Upload Business Logo",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16, // optional
              ),
            ),
            const KoreUploadCard(

              label: "Upload Your Business Logo",
              hint: "Max 3 MB",
              icon: Icons.cloud_upload_outlined,
            ),
            const SizedBox(height: 24),

            // Business Name (Registered)
            const KoreTextField(
              label: "Business Name (AS REGISTERED)",
              hint: "Jacob Meikle",
            ),
            const SizedBox(height: 16),

            // Business Name (DBA)
            const KoreTextField(
              label: "Business Name (DBA)",
              hint: "Jacob Meikle",
            ),
            const SizedBox(height: 16),
            const KoreDropdown(
              label: "Select your role",
              hint: "Select your role",
              items: ["Owner", "Manager", "Operator"],
            ),
            const SizedBox(height: 16),
            // Select Role

            // Business Address (with red border)
            const KoreTextField(
              label: "Business Address",
              hint: "Business Address",
            ),

            const SizedBox(height: 16),

            // Phone
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: KoreColors.border),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: "+1",
                      underline: const SizedBox(),
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(value: "+1", child: Text("+1")),
                        DropdownMenuItem(value: "+44", child: Text("+44")),
                        DropdownMenuItem(value: "+91", child: Text("+91")),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  flex: 3,
                  child: KoreTextField(
                    label: "",
                    hint: "(239) 555-0108",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Business Website
            const KoreTextField(
              label: "Business Website",
              hint: "Business Website",
            ),
            const SizedBox(height: 16),

            // Business Service Days
            const Text(
              "Business Service Days",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: KoreColors.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: "Mon",
                      items: const [
                        DropdownMenuItem(value: "Mon", child: Text("Mon")),
                        DropdownMenuItem(value: "Tue", child: Text("Tue")),
                        DropdownMenuItem(value: "Wed", child: Text("Wed")),
                        DropdownMenuItem(value: "Thu", child: Text("Thu")),
                        DropdownMenuItem(value: "Fri", child: Text("Fri")),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text("to"),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: KoreColors.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: "Fri",
                      items: const [
                        DropdownMenuItem(value: "Mon", child: Text("Mon")),
                        DropdownMenuItem(value: "Tue", child: Text("Tue")),
                        DropdownMenuItem(value: "Wed", child: Text("Wed")),
                        DropdownMenuItem(value: "Thu", child: Text("Thu")),
                        DropdownMenuItem(value: "Fri", child: Text("Fri")),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Business Hours
            const Text(
              "Business Hours",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: KoreColors.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: "9:00 am",
                      items: const [
                        DropdownMenuItem(value: "9:00 am", child: Text("9:00 am")),
                        DropdownMenuItem(value: "10:00 am", child: Text("10:00 am")),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text("to"),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: KoreColors.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      underline: const SizedBox(),
                      isExpanded: true,
                      value: "5:00 pm",
                      items: const [
                        DropdownMenuItem(value: "5:00 pm", child: Text("5:00 pm")),
                        DropdownMenuItem(value: "6:00 pm", child: Text("6:00 pm")),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Services Provided
            const Text(
              "Services Provided",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const KoreDropdown(
              label: "Select your role",
              hint: "Select Service",
              items: ["Owner", "Manager", "Operator"],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                Chip(
                  label: Text("Home Repairs & Maintenance"),
                  backgroundColor: Color(0xFFFFF3E0),
                ),
                Chip(
                  label: Text("Cleaning & Organization"),
                  backgroundColor: Color(0xFFE8F5E9),
                ),
                Chip(
                  label: Text("Renovations & Upgrades"),
                  backgroundColor: Color(0xFFFFEBEE),
                ),
              ],
            ),
            const SizedBox(height: 30),

            KoreButton(
              text: "Next",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VerifyInformationScreen(),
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
