import 'package:drift/drift.dart' as drift;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/diets_and_allergens.dart';
import 'package:masamea/core/constants/fitness_constants.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/services/backup_service.dart';
import 'package:masamea/core/services/notification_service.dart';
import 'package:masamea/core/services/today_meal_widget_service.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/profile/domain/nutrition_calculator.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _busyBackup = false;

  @override
  Widget build(BuildContext context, ) {
    final prefsAsync = ref.watch(userPreferencesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Setări')),
      body: prefsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (prefs) {
          final dietsText = prefs.diets
              .map((k) => DietType.fromKey(k)?.label ?? k)
              .join(', ');
          final mealsText = prefs.enabledMealTypes
              .map((k) => MealType.fromKey(k).label)
              .join(', ');

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
            children: [
              const TodayMealsWidgetCard(),
              const SizedBox(height: 20),
              const _SectionTitle('Profil corporal & Obiective sală'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.fitness_center_rounded),
                      title: const Text('Profilul meu'),
                      subtitle: Text(
                        '${prefs.weightKg.round()} kg • ${prefs.heightCm.round()} cm • ${FitnessGoal.fromKey(prefs.fitnessGoal).label} • ${prefs.gymWorkoutsPerWeek} antr./săpt.',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/profile'),
                    ),
                    const Divider(height: 1),
                    Builder(
                      builder: (_) {
                        final eff =
                            NutritionCalculator.resolveEffectiveTargets(prefs);
                        return ListTile(
                          leading: const Icon(Icons.calculate_outlined),
                          title: const Text('Necesarul meu zilnic'),
                          subtitle: Text(
                            '${eff.targetKcal} kcal • P ${eff.proteinGrams}g • C ${eff.carbsGrams}g • G ${eff.fatGrams}g',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => context.push('/profile/needs'),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.monitor_weight_outlined),
                      title: const Text('Jurnal de greutate'),
                      subtitle: const Text(
                        'Grafic evoluție & recalculare ținte la variație > 2 kg',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/profile/weight'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const _SectionTitle('Preferințe alimentare'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.tune_rounded),
                      title: const Text('Editează preferințele din onboarding'),
                      subtitle: Text(
                        '${prefs.householdSize} pers. • $dietsText',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/settings/preferences'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.restaurant_menu_rounded),
                      title: const Text('Mese & timp de gătit'),
                      subtitle: Text(
                        '$mealsText • ${prefs.maxCookMinutesPerDay >= 120 ? '60+ min/zi' : 'max ${prefs.maxCookMinutesPerDay} min/zi'}'
                        '${prefs.weeklyBudgetRon != null ? ' • ${prefs.weeklyBudgetRon!.round()} lei/săpt.' : ''}',
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.pie_chart_outline_rounded),
                      title: const Text('Nutriție & obiective zilnice'),
                      subtitle: Text(
                        prefs.targetDailyKcal != null ||
                                prefs.targetDailyProtein != null
                            ? '${prefs.targetDailyKcal ?? '-'} kcal • ${prefs.targetDailyProtein ?? '-'} g proteine'
                            : 'Opțional — apasă pentru a seta obiective',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/planner/nutrition'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.history_rounded),
                      title: const Text('Istoric & „Nu mai vreau”'),
                      subtitle: const Text(
                        'Rețete gătite, top preferate și rețete blocate',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/planner/history'),
                    ),
                    const Divider(height: 1),
                    Builder(
                      builder: (_) {
                        final allIngs =
                            ref.watch(allIngredientsStreamProvider).asData?.value ??
                                const [];
                        final confirmed =
                            allIngs.where((i) => i.isUserPrice).length;
                        final unconfirmed = allIngs.length - confirmed;
                        return ListTile(
                          leading: const Icon(Icons.payments_outlined),
                          title: const Text('Prețuri de referință Lidl'),
                          subtitle: Text(
                            allIngs.isEmpty
                                ? 'Tabel editabil de prețuri pentru buget'
                                : '$confirmed confirmate • $unconfirmed estimate (neconfirmate)',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => context.push('/settings/prices'),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const _SectionTitle('Notificări locale (offline)'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.event_repeat_rounded),
                      title: const Text('Planificare duminica seara'),
                      subtitle: Text(
                        'Reminder săptămânal la ora ${prefs.notifSundayPlanHour}:00',
                      ),
                      value: prefs.notifSundayPlanEnabled,
                      onChanged: (v) => _updateNotifPref(
                        UserPreferencesTableCompanion(
                          notifSundayPlanEnabled: drift.Value(v),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.ac_unit_rounded),
                      title: const Text('Scos carnea din congelator'),
                      subtitle: const Text('Reminder zilnic la 20:00'),
                      value: prefs.notifDefrostEnabled,
                      onChanged: (v) => _updateNotifPref(
                        UserPreferencesTableCompanion(
                          notifDefrostEnabled: drift.Value(v),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.shopping_bag_outlined),
                      title: const Text('Reminder cumpărături Lidl'),
                      subtitle: Text(
                        'În fiecare ${kWeekdayFullRo[prefs.notifShoppingWeekday]} la 09:00',
                      ),
                      value: prefs.notifShoppingEnabled,
                      onChanged: (v) => _updateNotifPref(
                        UserPreferencesTableCompanion(
                          notifShoppingEnabled: drift.Value(v),
                        ),
                      ),
                    ),
                    if (prefs.notifShoppingEnabled)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Wrap(
                          spacing: 6,
                          children: [
                            DateTime.friday,
                            DateTime.saturday,
                            DateTime.sunday,
                            DateTime.monday,
                          ].map((wd) {
                            return ChoiceChip(
                              label: Text(kWeekdayShortRo[wd] ?? ''),
                              selected: prefs.notifShoppingWeekday == wd,
                              onSelected: (_) => _updateNotifPref(
                                UserPreferencesTableCompanion(
                                  notifShoppingWeekday: drift.Value(wd),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notification_important_outlined),
                      title: const Text('Alertă expirare cămară'),
                      subtitle: Text(
                        'Cu ${prefs.notifExpiryDaysBefore} zile înainte de expirare',
                      ),
                      trailing: DropdownButton<int>(
                        value: prefs.notifExpiryDaysBefore,
                        underline: const SizedBox.shrink(),
                        items: const [1, 2, 3, 5, 7]
                            .map(
                              (d) => DropdownMenuItem(
                                value: d,
                                child: Text('$d zile'),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            _updateNotifPref(
                              UserPreferencesTableCompanion(
                                notifExpiryDaysBefore: drift.Value(v),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    if (!kIsWeb) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.notifications_active_outlined),
                        title: const Text('Testează notificarea locală'),
                        onTap: () async {
                          await NotificationService.instance
                              .requestPermissions();
                          await NotificationService.instance
                              .showTestNotification();
                        },
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const _SectionTitle('Aspect'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'system',
                        label: Text('Sistem'),
                        icon: Icon(Icons.brightness_auto_rounded),
                      ),
                      ButtonSegment(
                        value: 'light',
                        label: Text('Deschis'),
                        icon: Icon(Icons.light_mode_outlined),
                      ),
                      ButtonSegment(
                        value: 'dark',
                        label: Text('Întunecat'),
                        icon: Icon(Icons.dark_mode_outlined),
                      ),
                    ],
                    selected: {prefs.themeMode},
                    onSelectionChanged: (selection) async {
                      HapticFeedback.selectionClick();
                      final mode = selection.first;
                      await ref.read(appDatabaseProvider).savePreferences(
                            UserPreferencesTableCompanion(
                              themeMode: drift.Value(mode),
                            ),
                          );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const _SectionTitle('Backup & Sincronizare (JSON / iCloud Drive)'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.upload_file_rounded),
                      title: const Text('Exportă backup complet (JSON)'),
                      subtitle: const Text(
                        'Salvează local sau în iCloud Drive / Fișiere',
                      ),
                      trailing: _busyBackup
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.chevron_right_rounded),
                      onTap: _busyBackup ? null : _exportBackup,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.download_rounded),
                      title: const Text('Importă backup din JSON'),
                      subtitle: const Text(
                        'Restaurează rețete proprii, planuri, listă și cămară',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _busyBackup ? null : _importBackup,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const _SectionTitle('Despre MasaMea'),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.offline_pin_outlined),
                  title: Text('100% gratuit, local-first & privat'),
                  subtitle: Text(
                    'Toate datele rămân exclusiv pe dispozitivul tău în SQLite. Fără cont, fără abonamente, fără reclame, fără tracking.',
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _updateNotifPref(UserPreferencesTableCompanion companion) async {
    final db = ref.read(appDatabaseProvider);
    await db.savePreferences(companion);
    if (!kIsWeb) {
      await NotificationService.instance.requestPermissions();
      await NotificationService.instance.syncAllNotifications(db);
    }
  }

  Future<void> _exportBackup() async {
    setState(() => _busyBackup = true);
    try {
      final db = ref.read(appDatabaseProvider);
      await BackupService.exportAndShareFile(db);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backup-ul JSON a fost pregătit pentru salvare.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nu am putut exporta backup-ul: $e')),
      );
    } finally {
      if (mounted) setState(() => _busyBackup = false);
    }
  }

  Future<void> _importBackup() async {
    setState(() => _busyBackup = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final summary = await BackupService.pickAndImportFile(db);
      if (!mounted || summary == null) return;
      HapticFeedback.mediumImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Restaurat cu succes: ${summary.recipesRestored} rețete, ${summary.plansRestored} planuri, ${summary.pantryRestored} produse în cămară.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Eroare la import: $e')),
      );
    } finally {
      if (mounted) setState(() => _busyBackup = false);
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
