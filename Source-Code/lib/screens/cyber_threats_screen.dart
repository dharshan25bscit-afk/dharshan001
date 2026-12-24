import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class _ThreatInfo {
  final String title;
  final String risk;
  final IconData icon;
  final String summary;
  final String warningSign;
  final String lawfulStep;

  const _ThreatInfo({
    required this.title,
    required this.risk,
    required this.icon,
    required this.summary,
    required this.warningSign,
    required this.lawfulStep,
  });
}

class CyberThreatsScreen extends StatelessWidget {
  final VoidCallback? onOpenMenu;
  final VoidCallback onExploreLearn;

  const CyberThreatsScreen({
    super.key,
    this.onOpenMenu,
    required this.onExploreLearn,
  });

  static const List<_ThreatInfo> _threats = [
    _ThreatInfo(
      title: 'Phishing & Smishing',
      risk: 'High Risk',
      icon: Icons.phishing_rounded,
      summary: 'Fake emails, SMS, or WhatsApp messages impersonating banks, couriers, or officials.',
      warningSign: 'Urgent threats ("account blocked"), shortened URLs, requests for OTP/KYC.',
      lawfulStep: 'Do not click. Capture full screenshots and report as spam/phishing or on the cybercrime portal.',
    ),
    _ThreatInfo(
      title: 'UPI & Financial Fraud',
      risk: 'High Risk',
      icon: Icons.account_balance_wallet_rounded,
      summary: 'Scams using fake QR codes, collect requests, or remote-access apps to drain accounts.',
      warningSign: 'Being told to enter your PIN to "receive" money or install screen-sharing apps.',
      lawfulStep: 'Freeze your card/account immediately, call 1930 (India) or local helpline, and save UTR receipts.',
    ),
    _ThreatInfo(
      title: 'Identity Theft & Cloning',
      risk: 'High Risk',
      icon: Icons.badge_rounded,
      summary: 'Misuse of personal photos, ID cards, or phone numbers to impersonate you or apply for loans.',
      warningSign: 'Contacts reporting money requests from a lookalike account or unknown credit alerts.',
      lawfulStep: 'Document profile URLs, warn contacts, submit an impersonation report, and file a formal complaint.',
    ),
    _ThreatInfo(
      title: 'Malware & Ransomware',
      risk: 'High Risk',
      icon: Icons.bug_report_rounded,
      summary: 'Harmful files or APK downloads that steal passwords, spy on devices, or lock your data.',
      warningSign: 'Unexpected .apk/.zip attachments, pop-ups demanding payment, sudden battery drain.',
      lawfulStep: 'Disconnect from Wi-Fi/data, do not pay ransom, run trusted security tools, and seek technical help.',
    ),
    _ThreatInfo(
      title: 'Cyberstalking & Harassment',
      risk: 'Medium Risk',
      icon: Icons.warning_amber_rounded,
      summary: 'Repeated online abuse, threats, doxxing, or non-consensual sharing of private images.',
      warningSign: 'Persistent unwanted contact, exposure of home/phone details, intimidation or blackmail.',
      lawfulStep: 'Save unedited screenshots with dates and URLs, report and block the user, and contact authorities.',
    ),
    _ThreatInfo(
      title: 'Social Engineering',
      risk: 'Medium Risk',
      icon: Icons.psychology_rounded,
      summary: 'Psychological manipulation tricking people into revealing secrets or bypassing normal checks.',
      warningSign: 'Emotional pressure, secrecy demands, or authority figures asking for immediate transfers.',
      lawfulStep: 'Pause, verify through an independent official contact, and never act under artificial urgency.',
    ),
  ];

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
        title: const Text('Cyber Threats'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: [
                const InfoCallout(
                  icon: Icons.security_rounded,
                  title: 'Recognize Threats Before Acting',
                  body:
                      'Scammers rely on speed and confusion. Review the common cyber threats below to spot warning signs and respond lawfully.',
                  backgroundColor: AppColors.skyTint,
                  accentColor: AppColors.primaryBlue,
                ),
                const SizedBox(height: 16),
                ..._threats.map((threat) {
                  final isHigh = threat.risk == 'High Risk';
                  return Padding(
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
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: isHigh ? AppColors.dangerBg : AppColors.warningBg,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    threat.icon,
                                    color: isHigh ? AppColors.dangerRed : AppColors.warningAmber,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    threat.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isHigh ? AppColors.dangerBg : AppColors.warningBg,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    threat.risk,
                                    style: TextStyle(
                                      color: isHigh ? AppColors.dangerRed : AppColors.warningAmber,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              threat.summary,
                              style: TextStyle(
                                fontSize: 13.5,
                                height: 1.45,
                                color: isDark ? Colors.white.withValues(alpha: 0.85) : AppColors.slateText,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.warningBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Warning sign: ${threat.warningSign}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.deepNavy,
                                  height: 1.35,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Lawful response: ${threat.lawfulStep}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.deepNavy,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 14),
                const SectionHeader(title: 'Real-World Scenarios'),
                const SizedBox(height: 8),
                ..._scenarios.map(
                  (scenario) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: ExpansionTile(
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppColors.skyTint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.cases_outlined,
                            color: AppColors.primaryBlue,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          scenario.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                          ),
                        ),
                        subtitle: Text(
                          scenario.situation,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12.5, height: 1.35),
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.warningBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Risk to notice: ${scenario.risk}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.deepNavy,
                                height: 1.35,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.successBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Safe & lawful response: ${scenario.safeResponse}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.deepNavy,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ElevatedButton.icon(
                    onPressed: onExploreLearn,
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: const Text('Explore Detailed Guides'),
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

class _ScenarioCase {
  final String title;
  final String situation;
  final String risk;
  final String safeResponse;

  const _ScenarioCase({
    required this.title,
    required this.situation,
    required this.risk,
    required this.safeResponse,
  });
}

const List<_ScenarioCase> _scenarios = [
  _ScenarioCase(
    title: 'Urgent Call from a "Bank Officer"',
    situation:
        'A caller warns your debit card will be blocked in 10 minutes unless you read back the OTP just sent to your phone.',
    risk: 'Social engineering and OTP theft designed to authorize an immediate transfer.',
    safeResponse:
        'Hang up without sharing the OTP, save the caller number, and verify directly by calling the official number printed on the back of your card.',
  ),
  _ScenarioCase(
    title: 'Friend Asking for Emergency Cash Online',
    situation:
        'A social media account with your friend’s name and photo messages asking you to transfer money urgently to an unfamiliar UPI ID.',
    risk: 'Account cloning or hacked social media impersonation scam.',
    safeResponse:
        'Do not transfer money. Call your friend on their known phone number to verify, save screenshots of the fake chat, and report the impersonating account.',
  ),
  _ScenarioCase(
    title: 'Threatening Message Demanding Payment',
    situation:
        'An unknown sender threatens to share private photos or personal details unless you pay them immediately.',
    risk: 'Online extortion/blackmail — paying rarely stops further demands.',
    safeResponse:
        'Do not pay or argue. Capture unedited screenshots with usernames and timestamps, block the sender after saving evidence, and report to the cybercrime portal (1930 / cybercrime.gov.in in India) or local police.',
  ),
  _ScenarioCase(
    title: 'Free Game or App Sent as an APK Link',
    situation:
        'Someone shares a link promising a free paid app or game as a direct .apk download outside the official app store.',
    risk: 'Malware or spyware that can read messages, steal passwords, or capture OTPs.',
    safeResponse:
        'Do not install the file. Delete the message and download apps only from official verified app stores.',
  ),
];
