import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../widget/help_widget.dart';
import '../../../widget/ui_design.dart';
import 'analytics_controller.dart';

class AnalyticsScreen extends StatelessWidget {
  AnalyticsScreen({super.key});

  final controller = Get.put(AnalyticsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildDashboardHeader(
              title: "Analytics",
              subtitle: "Track your performance",
              icon: Icons.analytics_rounded,
              trailing: InkWell(
                onTap: ()=> controller.navigateTo(RouteNames.settingScreen),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.settings, color: Colors.white, size: 24),
                ),
              ),
              child: _rangeSelector(),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  spaceHeight(20),

                  _statsGrid(),

                  spaceHeight(20),

                  _engagementChart(),

                  spaceHeight(20),

                  _postingTimes(),

                  spaceHeight(20),

                  _platformBreakdown(),

                  spaceHeight(20),

                  _topPosts(),
                  spaceHeight(100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rangeSelector() {
    final ranges = ["7 days", "30 days", "90 days", "12 months"];

    return Obx(
      () => Row(
        children: List.generate(ranges.length, (index) {
          final selected = controller.selectedRange.value == index;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () => controller.changeRange(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: selected
                      ? const LinearGradient(
                          colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
                        )
                      : null,
                  color: selected ? null : Colors.white,
                ),
                child: Text(
                  ranges[index],
                  style: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _statsGrid() {
    return SizedBox(
      height: 260,
      child: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 1.35,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        children: [
          _statCard(
            Icons.people_alt_outlined,
            "Total Followers",
            "39.5K",
            "+2.4%",
            Colors.blue,
          ),
          _statCard(
            Icons.visibility_outlined,
            "Impressions",
            "128K",
            "+12%",
            Colors.indigo,
          ),
          _statCard(
            Icons.shield_outlined,
            "Engagement",
            "8.7K",
            "+5.3%",
            Colors.deepPurple,
          ),
          _statCard(
            Icons.trending_up,
            "Growth Rate",
            "+3.8%",
            "vs last month",
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _statCard(
    IconData icon,
    String title,
    String value,
    String growth,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(.15),
                child: Icon(icon, color: color),
              ),
              Text(growth, style: TextStyle(color: Colors.green.shade600)),
            ],
          ),
          Text(title),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _engagementChart() {
    return Container(
      height: 260,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Engagement Trend",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          spaceHeight(20),

          Expanded(
            child: BarChart(
              BarChartData(
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(show: false),
                barGroups: [
                  _bar(4),
                  _bar(6),
                  _bar(5),
                  _bar(8),
                  _bar(7),
                  _bar(9),
                  _bar(7),
                  _bar(10),
                  _bar(8),
                  _bar(9),
                  _bar(11),
                  _bar(9),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _bar(double y) {
    return BarChartGroupData(
      x: 1,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 12,
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
          ),
        ),
      ],
    );
  }

  Widget _postingTimes() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Best Posting Times",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          spaceHeight(18),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 35,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemBuilder: (_, index) {
              return Container(
                decoration: BoxDecoration(
                  color: index % 3 == 0
                      ? AppColors.primary
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _platformBreakdown() {
    return Column(
      children: [
        _platformTile("Instagram", "12.6K Followers", "4.8%", Colors.pink),
        spaceHeight(12),
        _platformTile("LinkedIn", "8.2K Followers", "3.2%", Colors.blue),
        spaceHeight(12),
        _platformTile("Facebook", "5.5K Followers", "2.1%", Colors.indigo),
        spaceHeight(12),
        _platformTile("Threads", "3.4K Followers", "5.6%", Colors.black),
      ],
    );
  }

  Widget _platformTile(
    String title,
    String followers,
    String engagement,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: const Icon(Icons.circle, color: Colors.white, size: 10),
          ),

          spaceWidth(12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                Text(followers, style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),

          Text(
            engagement,
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _topPosts() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Top Performing Posts",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          spaceHeight(18),

          _postRow("AI Marketing Hacks", "2.4K"),
          _postRow("How We Grew 300%", "1.8K"),
          _postRow("New Feature Launch", "1.2K"),
        ],
      ),
    );
  }

  Widget _postRow(String title, String likes) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          const Icon(Icons.favorite_border, color: Colors.red, size: 18),
          spaceWidth(6),
          Text(likes),
        ],
      ),
    );
  }
}
