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
            selectedIcon: const Icon(Icons.menu_
