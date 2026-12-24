import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'report_cybercrime_screen.dart';

class ReferenceScreen extends StatefulWidget {
  final ProgressStore store;
  final VoidCallback? onOpenMenu;

  const ReferenceScreen({super.key, required this.store, this.onOpenMenu});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _glossarySearch = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _glossarySearch.dispose();
    super.dispose();
  }

  void _copyValue(BuildContext context, String label, String value) {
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
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.onOpenMenu != null
              ? IconButton(
                  tooltip: 'Open navigation menu',
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: widget.onOpenMenu,
                )
              : null,
          title: const Text('Resources'),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: AppColors.primaryBlue,
            indicatorColor: AppColors.primaryBlue,
            tabs: [
              Tab(text: 'Quick Guide'),
              Tab(text: 'Action Steps'),
              Tab(text: 'Glossary'),
              Tab(text: 'Helplines'),
              Tab(text: 'FAQ'),
            ],
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: TabBarView(
                children: [
                  _buildQuickGuideTab(),
                  _buildChecklistTab(),
                  _buildGlossaryTab(),
                  _buildHelplinesTab(context),
                  _buildFaqTab(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickGuideTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: const [
        _GuideCard(
          icon: Icons.menu_book_rounded,
          title: 'Key Cyber Safety Definitions',
          items: [
            'Phishing: Fake emails/SMS/calls pretending to be trusted sources to steal passwords, OTPs, or money.',
            'Malware: Harmful software (viruses, spyware, ransomware) designed to damage devices or steal data.',
            'Identity Theft: Misusing someone’s name, photos, phone number, or ID documents without consent.',
            '2FA / MFA: An extra verification code (app/OTP/key) required along with your password.',
            'Doxxing: Publishing private information (address, phone number) online to harass or intimidate.',
          ],
          accentColor: AppColors.primaryBlue,
          backgroundColor: AppColors.skyTint,
        ),
        SizedBox(height: 12),
        _GuideCard(
          icon: Icons.warning_amber_rounded,
          title: 'Common Warning Signs',
          items: [
            'Urgent threats like "account blocked tonight" or tight countdown timers.',
            'Misspelled domain names, shortened URLs, or personal numbers claiming to be banks.',
            'Requests for OTPs, PINs, CVVs, or installing screen-sharing apps for a "refund".',
            'Unknown login alerts, unexpected password resets, or unfamiliar loan inquiries.',
          ],
          accentColor: AppColors.warningAmber,
          backgroundColor: AppColors.warningBg,
        ),
        SizedBox(height: 12),
        _GuideCard(
          icon: Icons.verified_user_rounded,
          title: 'Prevention Methods',
          items: [
            'Use unique 12+ character passphrases with a password manager and enable 2FA.',
            'Download apps only from official stores and keep your OS and browser updated.',
            'Verify urgent calls or messages independently using official apps or printed numbers.',
            'Set social media privacy controls, watermark ID copies, and avoid banking on public Wi-Fi.',
          ],
          accentColor: AppColors.secondaryBlue,
          backgroundColor: AppColors.skyTint,
        ),
        SizedBox(height: 12),
        _GuideCard(
          icon: Icons.gavel_rounded,
          title: 'Recommended Lawful Actions',
          items: [
            'Stop contact immediately and do not pay extra "recovery" or ransom fees.',
            'Capture unedited screenshots with URLs, sender numbers, timestamps, and UTR receipts.',
            'Freeze compromised cards/accounts through your official bank app or helpline.',
            'Report promptly to 1930 / cybercrime.gov.in (India) or your local cybercrime authority.',
          ],
          accentColor: AppColors.successGreen,
          backgroundColor: AppColors.successBg,
        ),
      ],
    );
  }

  Widget _buildChecklistTab() {
    final total = ShieldaData.emergencyChecklist.length;
    final done = widget.store.checkedSteps.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        const InfoCallout(
          icon: Icons.warning_amber_rounded,
          title: 'Stay Calm During an Incident',
          body:
              'Use this offline checklist right after a scam, unauthorized payment, or account takeover to protect yourself and preserve records.',
          backgroundColor: AppColors.skyTint,
          accentColor: AppColors.primaryBlue,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Immediate Response Checklist ($done/$total)',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            if (done > 0)
              TextButton(
                onPressed: widget.store.clearEmergencyChecklist,
                child: const Text('Reset'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        ...ShieldaData.emergencyChecklist.map((item) {
          final checked = widget.store.isStepChecked(item.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: CheckboxListTile(
                value: checked,
                onChanged: (_) => widget.store.toggleEmergencyStep(item.id),
                activeColor: AppColors.successGreen,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    decoration: checked ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    item.subtitle,
                    style: const TextStyle(fontSize: 13, height: 1.35),
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildGlossaryTab() {
    final q = _query.trim().toLowerCase();
    final items = ShieldaData.referenceItems.where((item) {
      return q.isEmpty ||
          item.term.toLowerCase().contains(q) ||
          item.definition.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: TextField(
            controller: _glossarySearch,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search key terms (e.g. 2FA, doxxing, evidence)...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _glossarySearch.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Text(
                    'No matching terms found.',
                    style: TextStyle(color: AppColors.mutedText),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.term,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.skyTint,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    item.category,
                                    style: const TextStyle(
                                      color: AppColors.primaryBlue,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.definition,
                              style: const TextStyle(fontSize: 13.5, height: 1.45),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Tip: ${item.actionTip}',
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
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildHelplinesTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Card(
          color: AppColors.skyTint,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            leading: const CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Icon(Icons.local_police_rounded, color: Colors.white),
            ),
            title: const Text(
              'How to Report Cybercrime in India',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: AppColors.deepNavy,
              ),
            ),
            subtitle: const Text(
              'Official channels, step-by-step reporting, and evidence preservation guide.',
              style: TextStyle(fontSize: 12.5, color: AppColors.slateText),
            ),
            trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.primaryBlue),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ReportCybercrimeScreen()),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        ...ShieldaData.helplines.map((contact) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.skyTint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(contact.icon, color: AppColors.primaryBlue),
                ),
                title: Text(
                  contact.title,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      contact.value,
                      style: const TextStyle(
                        color: AppColors.secondaryBlue,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contact.description,
                      style: const TextStyle(fontSize: 12.5, height: 1.35),
                    ),
                  ],
                ),
                trailing: IconButton(
                  tooltip: 'Copy',
                  icon: const Icon(Icons.copy_rounded, size: 20),
                  onPressed: () => _copyValue(context, contact.title, contact.value),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 6),
        const InfoCallout(
          icon: Icons.info_outline_rounded,
          title: 'Outside India?',
          body:
              'If you are in another country, contact your local police cybercrime unit, national consumer protection agency, or official bank fraud helpline directly.',
          backgroundColor: AppColors.warningBg,
          accentColor: AppColors.warningAmber,
        ),
      ],
    );
  }

  Widget _buildFaqTab() {
    const faqs = [
      (
        q: 'What is cyber safety and why does it matter?',
        a: 'Cyber safety means protecting your personal data, accounts, devices, and money while using the internet. Good habits help prevent scams, identity theft, and stressful financial losses.',
        tag: 'Cyber Safety',
      ),
      (
        q: 'Do I ever need to enter my UPI PIN to receive money?',
        a: 'No. Your UPI PIN is strictly for sending money out of your account. Never enter it or scan an unknown QR code to "receive" a payment or refund.',
        tag: 'Online Fraud',
      ),
      (
        q: 'What makes a password strong?',
        a: 'A strong password is a unique passphrase of at least 12–16 characters mixing words, numbers, and symbols. Avoid reusing passwords and store them safely in a trusted password manager with 2FA enabled.',
        tag: 'Passwords',
      ),
      (
        q: 'Is it safe to post photos of ID cards or boarding passes online?',
        a: 'No. Scammers can harvest barcodes, ID numbers, and personal details for impersonation or fraud. Always blur or hide sensitive information and review your social media privacy settings.',
        tag: 'Privacy',
      ),
      (
        q: 'What should I do first if I fall victim to online financial fraud in India?',
        a: 'Stop all contact, freeze your card or account through your official bank app, call the 1930 helpline immediately, and file a complaint on https://cybercrime.gov.in with screenshots and transaction IDs.',
        tag: 'Reporting',
      ),
      (
        q: 'Should I delete scam messages or chats after being targeted?',
        a: 'No. Keep unedited screenshots showing phone numbers, usernames, URLs, and dates/times before blocking or muting the sender. These records help banks and law enforcement investigate.',
        tag: 'Reporting',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        const InfoCallout(
          icon: Icons.help_outline_rounded,
          title: 'Frequently Asked Questions',
          body: 'Quick, plain-language answers to common cyber safety, fraud, password, privacy, and reporting questions.',
          backgroundColor: AppColors.skyTint,
          accentColor: AppColors.primaryBlue,
        ),
        const SizedBox(height: 14),
        ...faqs.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                title: Text(
                  item.q,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    item.tag,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      item.a,
                      style: const TextStyle(fontSize: 13.5, height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> items;
  final Color accentColor;
  final Color backgroundColor;

  const _GuideCard({
    required this.icon,
    required this.title,
    required this.items,
    required this.accentColor,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: accentColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(fontSize: 13.5, height: 1.42),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
