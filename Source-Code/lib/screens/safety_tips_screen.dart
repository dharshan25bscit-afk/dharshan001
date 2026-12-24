import 'package:flutter/material.dart';
import '../data/shielda_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class _TipCategory {
  final String title;
  final IconData icon;
  final List<String> tips;

  const _TipCategory({
    required this.title,
    required this.icon,
    required this.tips,
  });
}

class SafetyTipsScreen extends StatefulWidget {
  final VoidCallback? onOpenMenu;

  const SafetyTipsScreen({super.key, this.onOpenMenu});

  @override
  State<SafetyTipsScreen> createState() => _SafetyTipsScreenState();
}

class _SafetyTipsScreenState extends State<SafetyTipsScreen> {
  late int _tipIndex;

  @override
  void initState() {
    super.initState();
    _tipIndex = DateTime.now().day % ShieldaData.dailyTips.length;
  }

  void _nextTip() {
    setState(() {
      _tipIndex = (_tipIndex + 1) % ShieldaData.dailyTips.length;
    });
  }

  static const List<_TipCategory> _categories = [
    _TipCategory(
      title: 'Passwords & Account Security',
      icon: Icons.lock_outline_rounded,
      tips: [
        'Use a unique passphrase (12+ characters) for email, banking, and social accounts.',
        'Enable two-factor authentication (2FA), preferring an authenticator app over SMS.',
        'Regularly review logged-in devices and sign out of unrecognized sessions.',
      ],
    ),
    _TipCategory(
      title: 'Online Payments & Banking',
      icon: Icons.credit_card_rounded,
      tips: [
        'Never enter your UPI PIN or scan an unknown QR code to receive money.',
        'Set sensible daily transaction limits and keep instant SMS/email alerts enabled.',
        'Never install screen-sharing apps for callers claiming to offer refunds or tech support.',
      ],
    ),
    _TipCategory(
      title: 'Messages, Links & Calls',
      icon: Icons.mark_email_unread_outlined,
      tips: [
        'Pause before tapping urgent links threatening account suspension or offering prizes.',
        'Verify claims independently by calling the official number printed on your card or website.',
        'Avoid downloading .apk files or unknown attachments sent through chat apps.',
      ],
    ),
    _TipCategory(
      title: 'Privacy & Social Media',
      icon: Icons.privacy_tip_outlined,
      tips: [
        'Avoid sharing photos of ID cards, boarding passes, or bank statements publicly.',
        'Watermark ID copies with the purpose and date whenever submitted for verification.',
        'Review who can see your profile details, phone number, and contact list.',
      ],
    ),
    _TipCategory(
      title: 'Devices & Public Wi-Fi',
      icon: Icons.wifi_protected_setup_rounded,
      tips: [
        'Keep your operating system and apps updated to patch known security flaws.',
        'Avoid accessing banking apps over open, unsecured public Wi-Fi networks.',
        'Use a strong screen lock and enable remote find/erase features on your phone.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final tips = ShieldaData.dailyTips;
    final currentTip = tips[_tipIndex % tips.length];

    return Scaffold(
      appBar: AppBar(
        leading: widget.onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: widget.onOpenMenu,
              )
            : null,
        title: const Text('Safety Tips'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: [
                // Highlighted Daily Cyber Safety Tip card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.wb_sunny_rounded, color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          const Text(
                            'DAILY CYBER SAFETY TIP',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.7,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${_tipIndex + 1} / ${tips.length}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        currentTip,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          height: 1.45,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: _nextTip,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primaryBlue,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          ),
                          icon: const Icon(Icons.refresh_rounded, size: 17),
                          label: const Text('Next Tip'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const InfoCallout(
                  icon: Icons.tips_and_updates_rounded,
                  title: 'Small Daily Habits Prevent Big Losses',
                  body:
                      'Follow these practical cyber hygiene practices to reduce your exposure to scams, unauthorized access, and privacy misuse.',
                  backgroundColor: AppColors.skyTint,
                  accentColor: AppColors.primaryBlue,
                ),
                const SizedBox(height: 16),
                ..._categories.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: AppColors.skyTint,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Icon(
                                    category.icon,
                                    color: AppColors.primaryBlue,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    category.title,
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...category.tips.map(
                              (tip) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.check_circle_rounded,
                                        color: AppColors.successGreen,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        tip,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          height: 1.42,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
