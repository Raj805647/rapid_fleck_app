import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../widget/help_widget.dart';

import 'package:get/get.dart';
import '../../../widget/ui_design.dart';
import 'setting_controller.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});

  final controller = Get.put(SettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),

            spaceHeight(20),

            _profileCard(),

            spaceHeight(25),

            _sectionTitle("ACCOUNT"),

            spaceHeight(12),

            _accountSection(),

            spaceHeight(22),

            _sectionTitle("WORKSPACE"),

            spaceHeight(12),

            _workspaceSection(),

            spaceHeight(22),

            _sectionTitle("BILLING"),

            spaceHeight(12),

            _billingSection(),

            spaceHeight(22),

            _sectionTitle("SUPPORT"),

            spaceHeight(12),

            _supportSection(),

            spaceHeight(22),

            _logoutButton(),

            spaceHeight(30),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Text(
      "Settings",
      style: AppTextStyles.heading.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.black
      ),
    );
  }

  Widget _profileCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xff2E64FE),
                  Color(0xff7B2EFF),
                ],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text(
                "A",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          spaceWidth(14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Alex Johnson",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "alex@company.com",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Growth Plan",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _accountSection() {
    return _sectionCard(
      children: [
        _settingTile(
          icon: Icons.person_outline,
          title: "Profile Settings",
          subtitle: "Name, photo, timezone",
        ),
        _divider(),
        _settingTile(
          icon: Icons.shield_outlined,
          title: "Security",
          subtitle: "2FA, sessions, password",
        ),
        _divider(),
        _settingTile(
          icon: Icons.notifications_none,
          title: "Notifications",
          subtitle: "Alerts, reminders",
        ),
      ],
    );
  }

  Widget _workspaceSection() {
    return _sectionCard(
      children: [
        _settingTile(
          icon: Icons.link,
          title: "Connected Accounts",
          subtitle: "Manage platforms",
        ),
        _divider(),
        _settingTile(
          icon: Icons.groups_outlined,
          title: "Team Members",
          subtitle: "Roles & permissions",
        ),
        _divider(),
        _settingTile(
          icon: Icons.language,
          title: "Language & Region",
          subtitle: "Timezone, language",
        ),
      ],
    );
  }

  Widget _billingSection() {
    return _sectionCard(
      children: [
        _settingTile(
          icon: Icons.credit_card,
          title: "Subscription",
          subtitle: "Growth Plan • Active",
        ),
        _divider(),
        _settingTile(
          icon: Icons.receipt_long,
          title: "Billing History",
          subtitle: "Invoices, payments",
        ),
      ],
    );
  }

  Widget _supportSection() {
    return _sectionCard(
      children: [
        _settingTile(
          icon: Icons.help_outline,
          title: "Help Center",
          subtitle: "FAQs, guides",
        ),
        _divider(),
        _settingTile(
          icon: Icons.info_outline,
          title: "About",
          subtitle: "Version 2.1.0",
        ),
      ],
    );
  }

  Widget _sectionCard({
    required List<Widget> children,
  }) {
    return Container(
      decoration: _cardDecoration(),
      child: Column(children: children),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xffF4F7FC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 18,
                color: AppColors.primary,
              ),
            ),

            spaceWidth(12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _logoutButton() {
    return Container(
      height: 60,
      decoration: _cardDecoration(),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {},
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.logout,
                color: Colors.red,
              ),
              SizedBox(width: 10),
              Text(
                "Log Out",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.grey.shade700,
        fontWeight: FontWeight.bold,
        fontSize: 12,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade200,
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white.withOpacity(.96),
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.04),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
