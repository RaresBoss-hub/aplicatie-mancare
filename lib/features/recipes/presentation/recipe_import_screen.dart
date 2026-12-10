import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/features/recipes/data/recipe_importer.dart';

class RecipeImportScreen extends StatefulWidget {
  const RecipeImportScreen({super.key, this.initialTab = 'url'});

  final String initialTab;

  @override
  State<RecipeImportScreen> createState() => _RecipeImportScreenState();
}

class _RecipeImportScreenState extends State<RecipeImportScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _urlCtrl = TextEditingController();
  final _textCtrl = TextEditingController();

  bool _loading = false;
  String? _error;

  static const _sampleText = '''Paste rapide cu usturoi, spanac și brânză feta
Ingrediente:
- 250 g paste penne
- 200 g spanac proaspăt
- 150 g brânză feta
- 2 căței usturoi
- 2 linguri ulei de măsline

Mod de preparare:
1. Fierbe pastele în apă cu sare timp de 10 minute.
2. Călește usturoiul și spanacul în ulei de măsline timp de 3 minute.
3. Amestecă pastele cu spanacul, feta sfărâmată și 3 linguri din apa pastelor.''';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab == 'text' ? 1 : 0,
    );
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _urlCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _importUrl() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final draft = await RecipeImporter.importFromUrl(_urlCtrl.text);
      if (!mounted) return;
      context.pushReplacement('/recipes/new', extra: draft);
    } on RecipeImportException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _importText() {
    setState(() => _error = null);
    try {
      final draft = RecipeImporter.parseFromPastedText(_textCtrl.text);
      context.pushReplacement('/recipes/new', extra: draft);
    } on RecipeImportException catch (e) {
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Importă rețetă'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(icon: Icon(Icons.link_rounded), text: 'Din URL'),
            Tab(icon: Icon(Icons.content_paste_rounded), text: 'Din text'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Tab 1: Din URL (JSON-LD local)
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Extrage automat dintr-o pagină web',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Parsarea se face 100% local (schema.org/Recipe), fără niciun server extern. După import vei putea verifica și ajusta rețeta înainte de salvare.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _urlCtrl,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'Link-ul rețetei',
                  hintText: 'https://...',
                  prefixIcon: Icon(Icons.public_rounded),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 14),
                Card(
                  color: theme.colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _error!,
                      style: TextStyle(
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _loading ? null : _importUrl,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.download_rounded),
                label: Text(_loading ? 'Se extrage...' : 'Extrage rețeta'),
              ),
            ],
          ),
          // Tab 2: Din text lipit
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Lipește textul rețetei',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _textCtrl.text = _sampleText;
                        _error = null;
                      });
                    },
                    child: const Text('Încarcă exemplu'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Detectăm automat titlul, ingredientele cu cantități, raioanele Lidl și cronometrele din pași.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _textCtrl,
                maxLines: 12,
                decoration: const InputDecoration(
                  hintText:
                      'Titlu rețetă\n\nIngrediente:\n- 200 g ceapă\n...\n\nMod de preparare:\n1. ...',
                  alignLabelWithHint: true,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ],
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _importText,
                icon: const Icon(Icons.auto_fix_high_rounded),
                label: const Text('Analizează și previzualizează'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
