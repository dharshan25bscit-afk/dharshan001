import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AboutUsScreen extends StatelessWidget {
  final VoidCallback? onOpenMenu;

  const AboutUsScreen({super.key, this.onOpenMenu});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: onOpenMenu != null
            ? IconButton(
                tooltip: 'Open navigation menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: onOpenMenu,
              )
            : null,
        title: const Text('About Us'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                // Brand Banner
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      ShieldaLogo(size: 56, light: true),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SHIELDA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Cyber Safety & Legal Awareness Companion',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13.5,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Version 1.0.0 • Built with Flutter',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                const SectionHeader(title: 'Our Mission'),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Lack of accessible awareness about cyber safety can lead to confusion, '
                      'panic, or poor decisions. SHIELDA exists to provide clear, jargon-free '
                      'educational content that helps everyday users understand digital risks '
                      'and possible lawful next steps.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        color: isDark ? Colors.white.withValues(alpha: 0.88) : AppColors.slateText,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const SectionHeader(title: 'What SHIELDA Offers'),
                const SizedBox(height: 8),
                const _AboutItem(
                  icon: Icons.menu_book_rounded,
                  title: 'Topic-Based Explanations',
                  subtitle: 'Structured lessons paired with real-world examples and warning signs.',
                ),
                const SizedBox(height: 10),
                const _AboutItem(
                  icon: Icons.quiz_rounded,
                  title: 'Concept Testing',
                  subtitle: 'Scenario-based quizzes with instant feedback to reinforce safer habits.',
                ),
                const SizedBox(height: 10),
                const _AboutItem(
                  icon: Icons.shield_rounded,
                  title: 'Concise Offline Reference',
                  subtitle: 'An accessible emergency checklist, glossary, and official helplines.',
                ),

                const SizedBox(height: 18),

                const InfoCallout(
                  icon: Icons.balance_rounded,
                  title: 'Important Disclaimer',
                  body:
                      'SHIELDA is an educational awareness application and does not provide formal '
                      'legal advice or replace official law enforcement. If you experience an active '
                      'cyber incident, contact your local authorities or official cybercrime helpline immediately.',
                  backgroundColor: AppColors.warningBg,
                  accentColor: AppColors.warningAmber,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _AboutItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.skyTint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primaryBlue, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(subtitle, style: const TextStyle(fontSize: 13, height: 1.35)),
        ),
      ),
    );
  }
}
