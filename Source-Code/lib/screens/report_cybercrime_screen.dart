import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ReportCybercrimeScreen extends StatelessWidget {
  const ReportCybercrimeScreen({super.key});

  void _copy(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied: $value'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Cybercrime (India)'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                // Hero banner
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
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.local_police_rounded, color: Colors.white, size: 22),
                          SizedBox(width: 8),
                          Text(
                            'OFFICIAL INDIA REPORTING GUIDE',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Act quickly, stay calm,\nand preserve your evidence.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'If you suspect online financial fraud, impersonation, or cyber harassment in India, '
                        'use the official government channels below.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Official Channels
                const SectionHeader(title: 'Official Reporting Channels'),
                const SizedBox(height: 8),
                _ChannelCard(
                  icon: Icons.phone_in_talk_rounded,
                  title: 'National Cybercrime Helpline',
                  value: '1930',
                  description:
                      '24x7 toll-free number for immediate reporting of online financial fraud so banks can attempt to freeze suspicious funds.',
                  onCopy: () => _copy(context, 'Helpline', '1930'),
                ),
                const SizedBox(height: 10),
                _ChannelCard(
                  icon: Icons.language_rounded,
                  title: 'National Cyber Crime Reporting Portal',
                  value: 'https://cybercrime.gov.in',
                  description:
                      'Official portal to submit complaints for financial fraud, identity theft, cyberbullying, and other cyber offences, and to track status.',
                  onCopy: () => _copy(context, 'Portal URL', 'https://cybercrime.gov.in'),
                ),
                const SizedBox(height: 10),
                _ChannelCard(
                  icon: Icons.emergency_rounded,
                  title: 'Emergency Police Assistance',
                  value: '112',
                  description:
                      'Use for urgent threats, physical danger, or immediate law enforcement help anywhere in India.',
                  onCopy: () => _copy(context, 'Emergency', '112'),
                ),
                const SizedBox(height: 10),
                const Card(
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.skyTint,
                      child: Icon(Icons.credit_card_rounded, color: AppColors.primaryBlue),
                    ),
                    title: Text(
                      'Your Bank / Payment App Fraud Desk',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    subtitle: Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Text(
                        'Call the official toll-free number printed on the back of your card or use the official app to block compromised cards or UPI access.',
                        style: TextStyle(fontSize: 13, height: 1.38),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // Step-by-step reporting
                const SectionHeader(title: 'Step-by-Step Reporting Process'),
                const SizedBox(height: 8),
                const _StepListCard(
                  steps: [
                    'Stop all contact with the suspected scammer and do not send more money or OTPs.',
                    'Contact your bank or payment provider immediately to freeze affected cards or accounts.',
                    'Call 1930 right away for financial fraud so the incident can be flagged quickly.',
                    'File a detailed complaint on cybercrime.gov.in (or at your nearest police station / cyber cell).',
                    'Save your complaint Acknowledgement Number safely for bank and police follow-ups.',
                  ],
                ),

                const SizedBox(height: 22),

                // Preserving relevant information safely
                const SectionHeader(title: 'Preserving Relevant Information Safely'),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _EvidencePoint(
                          icon: Icons.screenshot_rounded,
                          text: 'Capture full, unedited screenshots showing phone numbers, usernames, URLs, and visible dates/times.',
                          isDark: isDark,
                        ),
                        _EvidencePoint(
                          icon: Icons.receipt_long_rounded,
                          text: 'Save bank statements, UPI/IMPS/NEFT transaction IDs (UTR numbers), and payment receipts.',
                          isDark: isDark,
                        ),
                        _EvidencePoint(
                          icon: Icons.call_rounded,
                          text: 'Keep call logs, SMS/email headers, suspicious links, and original PDFs or attachments without opening them.',
                          isDark: isDark,
                        ),
                        _EvidencePoint(
                          icon: Icons.cloud_done_outlined,
                          text: 'Store a safe backup copy of all records in a secure folder before blocking or muting the sender.',
                          isDark: isDark,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const InfoCallout(
                  icon: Icons.info_outline_rounded,
                  title: 'Educational Disclaimer',
                  body:
                      'This page provides general awareness about official cybercrime reporting channels in India. '
                      'It is not formal legal advice. Always verify current procedures on cybercrime.gov.in or consult a qualified lawyer.',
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

class _ChannelCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String description;
  final VoidCallback onCopy;

  const _ChannelCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.description,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: AppColors.skyTint,
          child: Icon(icon, color: AppColors.primaryBlue),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 3),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.secondaryBlue,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(description, style: const TextStyle(fontSize: 12.8, height: 1.38)),
          ],
        ),
        trailing: IconButton(
          tooltip: 'Copy',
          icon: const Icon(Icons.copy_rounded, size: 20),
          onPressed: onCopy,
        ),
      ),
    );
  }
}

class _StepListCard extends StatelessWidget {
  final List<String> steps;

  const _StepListCard({required this.steps});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(steps.length, (i) {
            return Padding(
              padding: EdgeInsets.only(bottom: i == steps.length - 1 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.skyTint,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        color: AppColors.primaryBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      steps[i],
                      style: const TextStyle(fontSize: 13.5, height: 1.42),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _EvidencePoint extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDark;

  const _EvidencePoint({
    required this.icon,
    required this.text,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.42,
                color: isDark ? Colors.white.withValues(alpha: 0.85) : AppColors.deepNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
