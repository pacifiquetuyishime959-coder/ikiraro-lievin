import 'package:flutter/material.dart';
import 'data/ikiraro_lievin_data.dart';

void main() {
  runApp(const IkiraroLievinApp());
}

class IkiraroLievinApp extends StatefulWidget {
  const IkiraroLievinApp({super.key});

  @override
  State<IkiraroLievinApp> createState() => _IkiraroLievinAppState();
}

class _IkiraroLievinAppState extends State<IkiraroLievinApp> {
  bool _isKirundi = false;
  bool _entered = false;
  bool _simpleMode = false;
  int _initialTab = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IKIRARO BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF283593),
          primary: const Color(0xFF283593),
          secondary: const Color(0xFFF57C00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
      ),
      home: !_entered
          ? LievinWelcomeScreen(
              isKirundi: _isKirundi,
              simpleMode: _simpleMode,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onSimpleModeChanged: (v) => setState(() => _simpleMode = v),
              onEnter: (tab) {
                setState(() {
                  _initialTab = tab;
                  _entered = true;
                });
              },
            )
          : LievinMainShell(
              isKirundi: _isKirundi,
              simpleMode: _simpleMode,
              initialTab: _initialTab,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class LievinWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final bool simpleMode;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<bool> onSimpleModeChanged;
  final ValueChanged<int> onEnter;

  const LievinWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.simpleMode,
    required this.onLanguageChanged,
    required this.onSimpleModeChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final titleSize = simpleMode ? 23.0 : 20.0;
    final bodySize = simpleMode ? 16.0 : 14.0;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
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
                      const Icon(Icons.connect_without_contact, color: Colors.amberAccent, size: 36),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'IKIRARO BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: titleSize, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Ibisekuru bibiri, ubumenyi bubiri, kazoza kamwe. »'
                        : '« Deux générations, deux expériences, un avenir commun. »',
                    style: TextStyle(color: Colors.amberAccent, fontSize: bodySize, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Abakuze n’urwaruka barumvikana, bakubahana kandi bakubaka hamwe.'
                        : 'Les générations se comprennent, se respectent et construisent ensemble.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(rn ? 'Hitamwo ururimi' : 'Choisir la langue', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: Text(rn ? 'Uburyo bworoshe (indome nini)' : 'Mode simplifié (personnes âgées)', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              value: simpleMode,
              onChanged: onSimpleModeChanged,
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF283593),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.forum),
                label: Text(
                  rn ? 'KUGANIRA N’ABANDI' : 'DIALOGUER AVEC UNE GÉNÉRATION',
                  style: TextStyle(fontSize: simpleMode ? 15.5 : 14, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(0),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF57C00),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.swap_horiz),
                label: Text(
                  rn ? 'KWIGA HAMWE' : 'APPRENDRE ENSEMBLE',
                  style: TextStyle(fontSize: simpleMode ? 15.5 : 14, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(1),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF283593),
                  side: const BorderSide(color: Color(0xFF283593), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.event),
                label: Text(
                  rn ? 'KWITABIRA IBIKORWA' : 'PARTICIPER À UNE ACTIVITÉ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LievinMainShell extends StatefulWidget {
  final bool isKirundi;
  final bool simpleMode;
  final int initialTab;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onBackHome;

  const LievinMainShell({
    super.key,
    required this.isKirundi,
    required this.simpleMode,
    required this.initialTab,
    required this.onLanguageChanged,
    required this.onBackHome,
  });

  @override
  State<LievinMainShell> createState() => _LievinMainShellState();
}

class _LievinMainShellState extends State<LievinMainShell> {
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
      LievinDialogueScreen(isKirundi: rn, simpleMode: widget.simpleMode),
      SkillSwapScreen(isKirundi: rn, simpleMode: widget.simpleMode),
      HeritageStoriesScreen(isKirundi: rn, simpleMode: widget.simpleMode),
      CommunityMeetingsScreen(isKirundi: rn, simpleMode: widget.simpleMode),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF283593),
        foregroundColor: Colors.white,
        title: const Text('IKIRARO BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF283593), fontWeight: FontWeight.bold, fontSize: 12),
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
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: rn ? 'Ikiyago' : 'Dialogue',
          ),
          NavigationDestination(
            icon: const Icon(Icons.swap_horiz_outlined),
            selectedIcon: const Icon(Icons.swap_horiz),
            label: rn ? 'Ubumenyi' : 'Compétences',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Inkuru' : 'Histoires',
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_outlined),
            selectedIcon: const Icon(Icons.event),
            label: rn ? 'Ibikorwa' : 'Rencontres',
          ),
        ],
      ),
    );
  }
}

class LievinDialogueScreen extends StatefulWidget {
  final bool isKirundi;
  final bool simpleMode;
  const LievinDialogueScreen({super.key, required this.isKirundi, required this.simpleMode});

  @override
  State<LievinDialogueScreen> createState() => _LievinDialogueScreenState();
}

class _LievinDialogueScreenState extends State<LievinDialogueScreen> {
  final Set<String> _voted = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final fs = widget.simpleMode ? 16.0 : 14.0;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lievinTopicsList.length,
      itemBuilder: (context, i) {
        final t = lievinTopicsList[i];
        final isVoted = _voted.contains(t.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? t.titleRn : t.titleFr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs + 1.5, color: const Color(0xFF1A237E))),
                const SizedBox(height: 6),
                Text(rn ? t.questionRn : t.questionFr, style: TextStyle(fontSize: fs, height: 1.35)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    icon: Icon(isVoted ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFF57C00)),
                    label: Text(
                      isVoted
                          ? (rn ? 'Ndavyize ✓' : 'Je comprends mieux ✓')
                          : (rn ? 'Ndavyize (${t.votes})' : 'Je comprends mieux (${t.votes})'),
                    ),
                    onPressed: () {
                      setState(() {
                        if (isVoted) {
                          _voted.remove(t.id);
                        } else {
                          _voted.add(t.id);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SkillSwapScreen extends StatefulWidget {
  final bool isKirundi;
  final bool simpleMode;
  const SkillSwapScreen({super.key, required this.isKirundi, required this.simpleMode});

  @override
  State<SkillSwapScreen> createState() => _SkillSwapScreenState();
}

class _SkillSwapScreenState extends State<SkillSwapScreen> {
  final List<SkillSwapItem> _items = List.from(initialSkillSwaps);
  final _skillCtrl = TextEditingController();
  final _detailCtrl = TextEditingController();
  String _offerType = 'YOUTH_TEACH';

  @override
  void dispose() {
    _skillCtrl.dispose();
    _detailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final fs = widget.simpleMode ? 15.5 : 13.5;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ..._items.map((item) {
          final isElder = item.type == 'ELDER_TEACH';
          return Card(
            color: isElder ? const Color(0xFFFFF8E1) : const Color(0xFFE8EAF6),
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isElder
                        ? (rn ? '🌟 Abakuze bigisha urwaruka' : '🌟 Transmission des aînés')
                        : (rn ? '📱 Urwaruka rwigisha abakuze' : '📱 Compétence numérique (jeunes)'),
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isElder ? const Color(0xFFE65100) : const Color(0xFF283593)),
                  ),
                  const SizedBox(height: 6),
                  Text(rn ? item.skillRn : item.skillFr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs + 1.5)),
                  const SizedBox(height: 4),
                  Text(rn ? item.detailRn : item.detailFr, style: TextStyle(fontSize: fs)),
                  const SizedBox(height: 4),
                  Text('📍 ${item.zone}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        Text(rn ? 'Tanga ubumenyi (Je veux transmettre)' : 'Proposer une compétence à partager', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _offerType,
          decoration: const InputDecoration(border: OutlineInputBorder(), filled: true, fillColor: Colors.white),
          items: const [
            DropdownMenuItem(value: 'YOUTH_TEACH', child: Text('Jeune → Aîné (numérique)')),
            DropdownMenuItem(value: 'ELDER_TEACH', child: Text('Aîné → Jeune (expérience / culture)')),
          ],
          onChanged: (v) => setState(() => _offerType = v ?? _offerType),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _skillCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Ubumenyi' : 'Compétence',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _detailCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro' : 'Détails',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF283593), foregroundColor: Colors.white),
          icon: const Icon(Icons.add),
          label: Text(rn ? 'Ongerako' : 'Publier l’offre'),
          onPressed: () {
            if (_skillCtrl.text.trim().isEmpty) return;
            setState(() {
              _items.insert(
                0,
                SkillSwapItem(
                  id: 'SS${_items.length + 1}',
                  type: _offerType,
                  skillFr: _skillCtrl.text.trim(),
                  skillRn: _skillCtrl.text.trim(),
                  detailFr: _detailCtrl.text.trim().isEmpty ? 'Séance d’échange ouverte.' : _detailCtrl.text.trim(),
                  detailRn: _detailCtrl.text.trim().isEmpty ? 'Igihe co kwigishanya.' : _detailCtrl.text.trim(),
                  zone: 'Bujumbura',
                ),
              );
              _skillCtrl.clear();
              _detailCtrl.clear();
            });
          },
        ),
      ],
    );
  }
}

class HeritageStoriesScreen extends StatelessWidget {
  final bool isKirundi;
  final bool simpleMode;
  const HeritageStoriesScreen({super.key, required this.isKirundi, required this.simpleMode});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final fs = widget.simpleMode ? 16.0 : 14.0;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: initialHeritageStories.length,
      itemBuilder: (context, i) {
        final s = initialHeritageStories[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? s.categoryRn : s.categoryFr, style: const TextStyle(fontSize: 12, color: Color(0xFFF57C00), fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(rn ? s.titleRn : s.titleFr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs + 2)),
                const SizedBox(height: 6),
                Text(rn ? s.contentRn : s.contentFr, style: TextStyle(fontSize: fs, height: 1.4)),
                const SizedBox(height: 6),
                Text('🔒 ${s.consentNote}', style: const TextStyle(fontSize: 12, color: Colors.black54, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CommunityMeetingsScreen extends StatefulWidget {
  final bool isKirundi;
  final bool simpleMode;
  const CommunityMeetingsScreen({super.key, required this.isKirundi, required this.simpleMode});

  @override
  State<CommunityMeetingsScreen> createState() => _CommunityMeetingsScreenState();
}

class _CommunityMeetingsScreenState extends State<CommunityMeetingsScreen> {
  final Set<String> _joined = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final fs = widget.simpleMode ? 15.5 : 13.5;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFE8EAF6), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? 'ℹ️ Abakuze batagira terefone bashobora kwitabira bafashijwe n’umufasha.'
                : 'ℹ️ Les personnes âgées sans smartphone peuvent participer grâce aux facilitateurs communautaires.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1A237E)),
          ),
        ),
        const SizedBox(height: 12),
        ...communityMeetingsList.map((m) {
          final isJoined = _joined.contains(m.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rn ? m.titleRn : m.titleFr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs + 2)),
                  const SizedBox(height: 4),
                  Text('📅 ${m.date} · 📍 ${m.location}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Text(rn ? m.descriptionRn : m.descriptionFr, style: TextStyle(fontSize: fs)),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isJoined ? Colors.grey : const Color(0xFF283593),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isJoined) {
                            _joined.remove(m.id);
                          } else {
                            _joined.add(m.id);
                          }
                        });
                      },
                      child: Text(isJoined ? (rn ? 'Wiyandikishije ✓' : 'Inscrit ✓') : (rn ? 'Kwitabira' : 'S’inscrire')),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
