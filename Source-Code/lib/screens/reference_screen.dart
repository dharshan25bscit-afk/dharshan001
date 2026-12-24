import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/shielda_data.dart';
import '../services/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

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
      length: 3,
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
            labelColor: AppColors.primaryBlue,
            indicatorColor: AppColors.primaryBlue,
            tabs: [
              Tab(text: 'Action Steps'),
              Tab(text: 'Glossary'),
              Tab(text: 'Helplines'),
            ],
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: TabBarView(
                children: [
                  _buildChecklistTab(),
                  _buildGlossaryTab(),
                  _buildHelplinesTab(context),
                ],
              ),
            ),
          ),
        ),
      ),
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
}
