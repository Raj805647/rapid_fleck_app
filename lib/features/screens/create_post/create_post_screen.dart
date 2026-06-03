import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widget/help_widget.dart';
import 'create_post_controller.dart';

class CreatePostScreen extends StatelessWidget {
  CreatePostScreen({super.key});

  final controller = Get.put(CreatePostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SingleChildScrollView(
        child: Column(
          children: [
            buildDashboardHeader(
              title: "Create Post",
              subtitle: "Craft your next viral content",
              icon: Icons.auto_awesome,
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("AI Tools"),

                  spaceHeight(14),

                  _toolsGrid(),

                  _sectionTitle("Tone"),

                  spaceHeight(12),

                  _toneChips(),

                  spaceHeight(24),

                  _sectionTitle("Platforms"),

                  spaceHeight(12),

                  _platformChips(),

                  spaceHeight(24),

                  _captionBox(),

                  spaceHeight(24),

                  _mediaSection(),

                  spaceHeight(24),

                  _scheduleSection(),

                  spaceHeight(30),

                  _bottomButtons(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toolsGrid() {
    return SizedBox(
      height: 260,
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.4,
        children: [
          _toolCard(Icons.auto_awesome, "Caption", "Generate captions"),
          _toolCard(Icons.tag, "Hashtags", "Smart hashtags"),
          _toolCard(Icons.campaign, "CTA", "Call to action"),
          _toolCard(Icons.search, "SEO", "Description"),
        ],
      ),
    );
  }

  Widget _toolCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white),
          ),

          const Spacer(),

          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

          spaceHeight(4),

          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _toneChips() {
    return Obx(
      () => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: controller.tones.map((tone) {
          final selected = controller.selectedTone.value == tone;

          return ChoiceChip(
            label: Text(tone),
            selected: selected,
            backgroundColor: Colors.white,
            elevation: 12,
            shadowColor: Colors.black,
            shape: ContinuousRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25),side: BorderSide(color: Colors.transparent)),
            onSelected: (_) => controller.changeTone(tone),
            selectedColor: AppColors.primary,
            labelStyle: TextStyle(
              color: selected ? Colors.white : Colors.black,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _platformChips() {
    return Obx(
      () => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: controller.platforms.map((platform) {
          final selected = controller.selectedPlatform.value == platform;

          return ChoiceChip(
            backgroundColor: Colors.white,
            elevation: 12,
            shadowColor: Colors.black,
            shape: ContinuousRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25),side: BorderSide(color: Colors.transparent)),
            label: Text(platform),
            selected: selected,
            onSelected: (_) => controller.changePlatform(platform),
            selectedColor: AppColors.primary,
            labelStyle: TextStyle(
              color: selected ? Colors.white : Colors.black,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _captionBox() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          TextField(
            controller: controller.captionController,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: "Write your caption or generate one with AI...",
              border: InputBorder.none,
            ),
          ),

          Row(
            children: [
              const Text("0 characters"),

              const Spacer(),

              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.auto_awesome),
                label: const Text("Generate"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _mediaSection() {
    return Row(
      children: [
        Expanded(
          child: _mediaCard(
            icon: Icons.photo_library_outlined,
            title: "Gallery",
            subtitle: "Upload image",
          ),
        ),

        spaceWidth(12),

        Expanded(
          child: _mediaCard(
            icon: Icons.auto_fix_high,
            title: "AI Generate",
            subtitle: "Create with AI",
          ),
        ),
      ],
    );
  }

  Widget _mediaCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),

          spaceHeight(12),

          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),

          spaceHeight(4),

          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Color(0xff1F2937),
      ),
    );
  }

  Widget _keywordField() {
    return Container(
      height: 120,
      margin: EdgeInsets.symmetric(horizontal: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Keyword / Topic",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          spaceHeight(12),

          Container(
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xffF5F7FB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              controller: controller.keywordController,
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
                hintText: "e.g. Social media marketing tips",
                hintStyle: TextStyle(color: Colors.grey.shade500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scheduleSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text("Schedule"),
            trailing: Text(
              "Select date & time",
              style: TextStyle(color: AppColors.primary),
            ),
          ),

          Obx(
            () => SwitchListTile(
              value: controller.autoPublish.value,
              onChanged: controller.toggleAutoPublish,
              title: const Text("Auto Publish"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            child: const Text("Save Draft"),
          ),
        ),

        spaceWidth(12),

        Expanded(
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
              ),
              child: const Text(
                "Publish Now",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
