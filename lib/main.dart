import 'package:flutter/material.dart';
import 'data/ubutabazi_data.dart';

void main() {
  runApp(const UbutabaziApp());
}

class UbutabaziApp extends StatefulWidget {
  const UbutabaziApp({super.key});

  @override
  State<UbutabaziApp> createState() => _UbutabaziAppState();
}

class _UbutabaziAppState extends State<UbutabaziApp> {
  bool _isKirundi = false;
  bool _entered = false;
  int _initialTab = 0;
  final List<EmergencyAlert> _alerts = List.from(initialEmergencyAlerts);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UBUTABAZI BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC62828),
          primary: const Color(0xFFC62828),
          secondary: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFDF5F5),
      ),
      home: !_entered
          ? UbutabaziWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (tab) {
                setState(() {
                  _initialTab = tab;
                  _entered = true;
                });
              },
            )
          : UbutabaziMainShell(
              isKirundi: _isKirundi,
              initialTab: _initialTab,
              alerts: _alerts,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddAlert: (a) => setState(() => _alerts.insert(0, a)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class UbutabaziWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onEnter;

  const UbutabaziWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFB71C1C), Color(0xFFD32F2F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.emergency, color: Colors.white, size: 36),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'UBUTABAZI BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Buri segonda irafise agaciro. Twige gutabara no gusaba ubufasha. »'
                        : '« Chaque seconde compte. Apprenons à agir et à demander de l’aide. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Ubutabazi bw’ibanze, kumenyesha amasanganya n’uguhamagara abatabazi.'
                        : 'Signalement rapide des accidents et fiches de premiers secours hors-ligne.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC62828),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.warning_amber),
                label: Text(
                  rn ? 'MENYESHA ISANGANYA' : 'SIGNALER UNE URGENCE',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(0),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.medical_services_outlined),
                label: Text(
                  rn ? 'UBUTABAZI BW’IBANZE' : 'PREMIERS GESTES (HORS-LIGNE)',
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(1),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFC62828),
                  side: const BorderSide(color: Color(0xFFC62828), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.phone_in_talk),
                label: Text(rn ? 'Inomero z’ubutabazi' : 'Voir les numéros d’urgence'),
                onPressed: () => onEnter(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UbutabaziMainShell extends StatefulWidget {
  final bool isKirundi;
  final int initialTab;
  final List<EmergencyAlert> alerts;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<EmergencyAlert> onAddAlert;
  final VoidCallback onBackHome;

  const UbutabaziMainShell({
    super.key,
    required this.isKirundi,
    required this.initialTab,
    required this.alerts,
    required this.onLanguageChanged,
    required this.onAddAlert,
    required this.onBackHome,
  });

  @override
  State<UbutabaziMainShell> createState() => _UbutabaziMainShellState();
}

class _UbutabaziMainShellState extends State<UbutabaziMainShell> {
  late int _tab;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      ReportAccidentScreen(isKirundi: rn, alerts: widget.alerts, onAddAlert: widget.onAddAlert),
      FirstAidScreen(isKirundi: rn),
      AlertsFollowUpScreen(isKirundi: rn, alerts: widget.alerts),
      EmergencyNumbersScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
        title: const Text('UBUTABAZI BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFFC62828), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined),
            selectedIcon: const Icon(Icons.warning_amber),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.medical_services_outlined),
            selectedIcon: const Icon(Icons.medical_services),
            label: rn ? 'Ubutabazi' : 'Gestes',
          ),
          NavigationDestination(
            icon: const Icon(Icons.list_alt_outlined),
            selectedIcon: const Icon(Icons.list_alt),
            label: rn ? 'Suivi' : 'Suivi',
          ),
          NavigationDestination(
            icon: const Icon(Icons.phone_outlined),
            selectedIcon: const Icon(Icons.phone),
            label: rn ? 'Inomero' : 'Appels',
          ),
        ],
      ),
    );
  }
}

class ReportAccidentScreen extends StatefulWidget {
  final bool isKirundi;
  final List<EmergencyAlert> alerts;
  final ValueChanged<EmergencyAlert> onAddAlert;

  const ReportAccidentScreen({
    super.key,
    required this.isKirundi,
    required this.alerts,
    required this.onAddAlert,
  });

  @override
  State<ReportAccidentScreen> createState() => _ReportAccidentScreenState();
}

class _ReportAccidentScreenState extends State<ReportAccidentScreen> {
  String _type = 'Accident de circulation';
  String _victims = '1 à 2 personnes (approximatif)';
  final _locationCtrl = TextEditingController(text: 'Bujumbura — Près d’un repère visible');
  final _noteCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _locationCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final types = [
      'Accident de circulation',
      'Noyade',
      'Incendie',
      'Chute ou blessure grave',
      'Malaise ou perte de connaissance',
      'Brûlure',
      'Autre urgence',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? '⚠️ Iyi ni démo ata interineti. Mu gihe c’isanganya ry’ukuri, hamagara ubwo nyene inomero z’ubutabazi.'
                : '⚠️ Mode démonstration hors-ligne : en cas d’urgence réelle sans connexion, appelez directement les services d’urgence par téléphone.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'Menyesha isanganya' : 'SIGNALER UN ACCIDENT',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFFB71C1C)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _type,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’isanganya' : 'Catégorie d’urgence',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: types.map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 13.5)))).toList(),
          onChanged: (v) => setState(() => _type = v ?? _type),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _locationCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Karitiye / Ibarabara)' : 'Localisation / repère visible',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _victims,
          decoration: InputDecoration(
            labelText: rn ? 'Abantu bahuye n’isanganya' : 'Nombre approximatif de victimes',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: '1 à 2 personnes (approximatif)', child: Text('1 à 2 personnes')),
            DropdownMenuItem(value: '3 personnes ou plus', child: Text('3 personnes ou plus')),
            DropdownMenuItem(value: 'Je ne sais pas', child: Text('Je ne sais pas')),
          ],
          onChanged: (v) => setState(() => _victims = v ?? _victims),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro vyihuta' : 'Informations utiles (sans danger)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC62828),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'RUNGIKA IMENYESHA' : 'ENVOYER LE SIGNALEMENT'),
          onPressed: () {
            if (_noteCtrl.text.trim().isEmpty) return;
            final ref = 'UB-2026-00${widget.alerts.length + 1}';
            widget.onAddAlert(
              EmergencyAlert(
                refId: ref,
                type: _type,
                location: _locationCtrl.text.trim().isEmpty ? 'Bujumbura' : _locationCtrl.text.trim(),
                victimsInfo: _victims,
                statusFr: 'Enregistré (démo / en attente d’envoi)',
                statusRn: 'Vyabitswe (démo)',
                note: _noteCtrl.text.trim(),
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _noteCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Imenyesha ryabitswe. Inomero : $_lastRef'
                    : 'Signalement enregistré (mode démo hors-ligne). Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class FirstAidScreen extends StatelessWidget {
  final bool isKirundi;
  const FirstAidScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: firstAidGuidesList.length,
      itemBuilder: (context, i) {
        final g = firstAidGuidesList[i];
        final steps = rn ? g.stepsRn : g.stepsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(g.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? g.titleRn : g.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: steps.map((s) => Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('• $s', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                      )).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class AlertsFollowUpScreen extends StatelessWidget {
  final bool isKirundi;
  final List<EmergencyAlert> alerts;

  const AlertsFollowUpScreen({super.key, required this.isKirundi, required this.alerts});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: alerts.length,
      itemBuilder: (context, i) {
        final a = alerts[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: const Color(0xFFC62828), borderRadius: BorderRadius.circular(6)),
                      child: Text(a.refId, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    const Spacer(),
                    Text(a.date, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(a.type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('📍 ${a.location}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                Text('👥 ${a.victimsInfo}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(a.note, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 6),
                Text('• ${rn ? a.statusRn : a.statusFr}', style: const TextStyle(fontSize: 12.5, color: Color(0xFF1565C0), fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class EmergencyNumbersScreen extends StatelessWidget {
  final bool isKirundi;
  const EmergencyNumbersScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...emergencyContactsList.map((c) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFC62828),
                  radius: 26,
                  child: Text(c.number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ),
                title: Text(rn ? c.labelRn : c.labelFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                subtitle: Text(rn ? c.noteRn : c.noteFr, style: const TextStyle(fontSize: 12.5)),
              ),
            )),
      ],
    );
  }
}
