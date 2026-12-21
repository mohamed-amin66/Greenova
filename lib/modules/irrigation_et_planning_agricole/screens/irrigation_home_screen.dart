// Écran principal - Module 6 : Irrigation et planning agricole
//
// Trois onglets :
//  • Planning    : arrosages du jour et des 7 prochains jours, oublis récents
//  • Programmes  : programmes récurrents par parcelle (activer / modifier)
//  • Historique  : arrosages effectués, filtrés par parcelle et par culture

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/field_art.dart';
import '../models/irrigation_models.dart';
import '../providers/irrigation_provider.dart';
import '../services/location_service.dart';
import '../services/recurrence.dart';
import '../widgets/irrigation_widgets.dart';
import 'record_form_screen.dart';
import 'schedule_form_screen.dart';

class IrrigationHomeScreen extends StatefulWidget {
  const IrrigationHomeScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<IrrigationHomeScreen> createState() => _IrrigationHomeScreenState();
}

class _IrrigationHomeScreenState extends State<IrrigationHomeScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 3, vsync: this, initialIndex: widget.initialTab)
    ..addListener(() {
      if (!_tabs.indexIsChanging) setState(() {});
    });

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Irrigation'),
        bottom: TabBar(
          controller: _tabs,
          labelColor: GreenovaColors.water,
          indicatorColor: GreenovaColors.water,
          unselectedLabelColor: GreenovaColors.inkMuted,
          labelStyle: const TextStyle(fontWeight: FontWeight.w800),
          tabs: const [
            Tab(key: Key('tab_planning'), text: 'Planning'),
            Tab(key: Key('tab_schedules'), text: 'Programmes'),
            Tab(key: Key('tab_history'), text: 'Historique'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _PlanningTab(onCreateSchedule: () => openScheduleForm(context)),
          _SchedulesTab(onCreateSchedule: () => openScheduleForm(context)),
          const _HistoryTab(),
        ],
      ),
      floatingActionButton: _tabs.index == 1
          ? FloatingActionButton.extended(
              key: const Key('irrigation_fab_schedule'),
              backgroundColor: GreenovaColors.water,
              foregroundColor: Colors.white,
              onPressed: () => openScheduleForm(context),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Programme'),
            )
          : FloatingActionButton.extended(
              key: const Key('irrigation_fab_record'),
              backgroundColor: GreenovaColors.water,
              foregroundColor: Colors.white,
              onPressed: () => openRecordForm(context, context.read<IrrigationProvider>().draftFree()),
              icon: const Icon(Icons.water_drop_rounded),
              label: const Text('Noter un arrosage'),
            ),
    );
  }
}

Future<void> openScheduleForm(BuildContext context, [IrrigationSchedule? schedule]) {
  final location = context.read<LocationService>();
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => ScheduleFormScreen(schedule: schedule, location: location)),
  );
}

Future<void> openRecordForm(BuildContext context, IrrigationRecord record, {bool isNew = true}) {
  final location = context.read<LocationService>();
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => RecordFormScreen(record: record, location: location, isNew: isNew)),
  );
}

// =====================================================================
// PLANNING
// =====================================================================

class _PlanningTab extends StatelessWidget {
  const _PlanningTab({required this.onCreateSchedule});

  final VoidCallback onCreateSchedule;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<IrrigationProvider>();
    final now = p.now;
    final agenda = p.agenda(now, 7);
    final missed = p.missed.where((m) => !isSameDay(m.at, now)).toList();
    final byDay = <DateTime, List<PlannedIrrigation>>{};
    for (final item in agenda) {
      byDay.putIfAbsent(dateOnly(item.at), () => []).add(item);
    }
    final today = dateOnly(now);
    final todayItems = byDay[today] ?? const <PlannedIrrigation>[];
    final todayWater = todayItems.fold<double>(0, (s, i) => s + i.schedule.waterLitres);
    final todayDone = todayItems.where((i) => i.status == PlannedStatus.done).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        _NextHeader(next: p.next, now: now, todayCount: todayItems.length, todayDone: todayDone, todayWater: todayWater),
        if (p.remindersSupported && !p.remindersPermitted && p.activeSchedules.isNotEmpty) ...[
          const SizedBox(height: 12),
          _RemindersOffBanner(onEnable: () => p.enableReminders()),
        ],
        if (p.schedules.isEmpty)
          EmptyState(
            icon: Icons.water_drop_outlined,
            title: 'Aucun programme',
            message: "Créez un programme pour chaque parcelle : Greenova vous rappellera l'heure d'arroser, même sans Internet.",
            action: FilledButton.icon(
              key: const Key('planning_create_schedule'),
              onPressed: onCreateSchedule,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Créer un programme'),
            ),
          ),
        if (missed.isNotEmpty) ...[
          const SizedBox(height: 22),
          SectionLabel('Oubliés ces derniers jours', trailing: Pill(
            label: '${missed.length}',
            foreground: GreenovaColors.danger,
            background: const Color(0xFFF6DCD5),
          )),
          for (final m in missed) _PlannedTile(item: m, now: now, showDay: true),
        ],
        if (p.schedules.isNotEmpty)
          for (var i = 0; i < 7; i++) ...() {
            final day = DateTime(today.year, today.month, today.day + i);
            final items = byDay[day] ?? const <PlannedIrrigation>[];
            if (items.isEmpty && i != 0) return const <Widget>[];
            return <Widget>[
              const SizedBox(height: 22),
              SectionLabel(frRelativeDay(day, now)),
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text("Pas d'arrosage prévu aujourd'hui.", style: TextStyle(color: GreenovaColors.inkMuted)),
                ),
              for (final item in items) _PlannedTile(item: item, now: now),
            ];
          }(),
      ],
    );
  }
}

class _NextHeader extends StatelessWidget {
  const _NextHeader({required this.next, required this.now, required this.todayCount, required this.todayDone, required this.todayWater});

  final PlannedIrrigation? next;
  final DateTime now;
  final int todayCount;
  final int todayDone;
  final double todayWater;

  @override
  Widget build(BuildContext context) {
    final n = next;
    return WaterHeader(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PROCHAIN ARROSAGE',
              style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.3)),
          const SizedBox(height: 6),
          if (n == null)
            Text('Rien de prévu', style: AppTheme.display(26, color: Colors.white))
          else ...[
            Text(
              n.status == PlannedStatus.dueNow ? 'Maintenant · ${frTime(n.at)}' : '${frRelativeDay(n.at, now)} · ${frTime(n.at)}',
              key: const Key('planning_next'),
              style: AppTheme.display(26, color: Colors.white),
            ),
            const SizedBox(height: 2),
            Text(n.schedule.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              _HeaderStat(label: "Aujourd'hui", value: '$todayDone / $todayCount'),
              const SizedBox(width: 10),
              _HeaderStat(label: 'Eau prévue', value: formatLitres(todayWater)),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  const _HeaderStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

class _RemindersOffBanner extends StatelessWidget {
  const _RemindersOffBanner({required this.onEnable});

  final VoidCallback onEnable;

  @override
  Widget build(BuildContext context) {
    return LeafCard(
      color: GreenovaColors.wheatLight,
      child: Row(
        children: [
          const Icon(Icons.notifications_off_outlined, color: GreenovaColors.soil),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('Les rappels sont désactivés : vous ne serez pas prévenu à l\'heure d\'arroser.',
                style: TextStyle(fontSize: 13)),
          ),
          TextButton(key: const Key('reminders_enable'), onPressed: onEnable, child: const Text('Activer')),
        ],
      ),
    );
  }
}

class _PlannedTile extends StatelessWidget {
  const _PlannedTile({required this.item, required this.now, this.showDay = false});

  final PlannedIrrigation item;
  final DateTime now;
  final bool showDay;

  @override
  Widget build(BuildContext context) {
    final s = item.schedule;
    final done = item.status == PlannedStatus.done;
    final record = item.record;
    final key = '${s.id}_${dayKey(item.at)}';
    final canMark = !done && !item.at.isAfter(now.add(const Duration(hours: 12)));
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: LeafCard(
        onTap: () {
          if (record != null) {
            openRecordForm(context, record, isNew: false);
          } else {
            openScheduleForm(context, s);
          }
        },
        child: Row(
          children: [
            Column(
              children: [
                Text(frTime(item.at), style: AppTheme.display(18, color: done ? GreenovaColors.inkMuted : GreenovaColors.ink)),
                if (showDay) Text(frShortDate(item.at), style: const TextStyle(fontSize: 11, color: GreenovaColors.inkMuted)),
              ],
            ),
            Container(
              width: 3,
              height: 42,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: done ? GreenovaColors.sprout : GreenovaColors.water,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.name, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 10,
                    runSpacing: 4,
                    children: [
                      InfoLine(icon: Icons.timer_outlined, text: formatMinutes(record?.durationMinutes ?? s.durationMinutes)),
                      InfoLine(icon: Icons.water_drop_outlined, text: formatLitres(record?.waterLitres ?? s.waterLitres)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (canMark)
              FilledButton.tonal(
                key: Key('planned_done_$key'),
                style: FilledButton.styleFrom(
                  backgroundColor: item.status == PlannedStatus.missed ? const Color(0xFFF6DCD5) : const Color(0xFFD9ECF1),
                  foregroundColor: item.status == PlannedStatus.missed ? GreenovaColors.danger : const Color(0xFF235F74),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  // Le thème rend les FilledButton pleine largeur : ici, taille du contenu.
                  minimumSize: const Size(64, 40),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () => openRecordForm(context, context.read<IrrigationProvider>().draftFromPlanned(item)),
                child: const Text('Fait ?'),
              )
            else
              StatusPill(key: Key('planned_status_$key'), status: item.status),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// PROGRAMMES
// =====================================================================

class _SchedulesTab extends StatelessWidget {
  const _SchedulesTab({required this.onCreateSchedule});

  final VoidCallback onCreateSchedule;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<IrrigationProvider>();
    if (p.schedules.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          EmptyState(
            icon: Icons.event_repeat_rounded,
            title: 'Pas encore de programme',
            message: 'Un programme = une parcelle, un rythme (chaque jour, tous les N jours ou jours fixes), une heure et un rappel.',
            action: FilledButton.icon(
              onPressed: onCreateSchedule,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Créer un programme'),
            ),
          ),
        ],
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        _RemindersStatus(provider: p),
        const SizedBox(height: 18),
        SectionLabel('${p.schedules.length} programme${p.schedules.length > 1 ? 's' : ''}'),
        for (final s in p.schedules)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: _ScheduleCard(schedule: s, next: s.isActive ? nextOccurrence(s, p.now) : null, now: p.now),
          ),
      ],
    );
  }
}

class _RemindersStatus extends StatelessWidget {
  const _RemindersStatus({required this.provider});

  final IrrigationProvider provider;

  @override
  Widget build(BuildContext context) {
    final p = provider;
    final String text;
    final IconData icon;
    if (!p.remindersSupported) {
      icon = Icons.phonelink_off_rounded;
      text = 'Rappels disponibles uniquement sur le téléphone (pas dans le navigateur).';
    } else if (!p.remindersPermitted) {
      icon = Icons.notifications_off_outlined;
      text = 'Rappels désactivés dans les réglages du téléphone.';
    } else {
      icon = Icons.notifications_active_outlined;
      text = '${p.scheduledReminders} rappel${p.scheduledReminders > 1 ? 's' : ''} programmé${p.scheduledReminders > 1 ? 's' : ''} sur les 30 prochains jours, sans Internet.';
    }
    return LeafCard(
      color: const Color(0xFFD9ECF1),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF235F74)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, key: const Key('reminders_status'), style: const TextStyle(fontSize: 13))),
          if (p.remindersSupported && !p.remindersPermitted)
            TextButton(onPressed: () => p.enableReminders(), child: const Text('Activer'))
          else if (p.remindersSupported)
            TextButton(
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                await p.sendTestReminder();
                messenger.showSnackBar(const SnackBar(content: Text('Notification de test envoyée')));
              },
              child: const Text('Tester'),
            ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({required this.schedule, required this.next, required this.now});

  final IrrigationSchedule schedule;
  final DateTime? next;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final s = schedule;
    final n = next;
    return Opacity(
      opacity: s.isActive ? 1 : 0.6,
      child: LeafCard(
        onTap: () => openScheduleForm(context, s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const LeafBadge(icon: Icons.water_drop_rounded, color: GreenovaColors.water, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.name, overflow: TextOverflow.ellipsis, style: AppTheme.display(17)),
                      const SizedBox(height: 2),
                      Text(s.rhythmLabel, style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted)),
                    ],
                  ),
                ),
                Switch(
                  key: Key('schedule_switch_${s.id}'),
                  value: s.isActive,
                  onChanged: (v) => context.read<IrrigationProvider>().setScheduleActive(s.id, v),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                InfoLine(icon: Icons.timer_outlined, text: formatMinutes(s.durationMinutes)),
                InfoLine(icon: Icons.water_drop_outlined, text: formatLitres(s.waterLitres)),
                InfoLine(
                  icon: Icons.notifications_none_rounded,
                  text: s.reminderMinutesBefore == 0 ? "Rappel à l'heure" : 'Rappel ${s.reminderMinutesBefore} min avant',
                ),
                if (s.hasPlotLocation) const InfoLine(icon: Icons.location_on_outlined, text: 'Localisée', color: GreenovaColors.leaf),
                if (s.endDate != null) InfoLine(icon: Icons.event_busy_outlined, text: "Jusqu'au ${frShortDateYear(s.endDate!)}"),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              !s.isActive
                  ? 'En pause'
                  : n == null
                      ? 'Programme terminé'
                      : 'Prochain : ${frRelativeDay(n, now).toLowerCase()} à ${frTime(n)}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: s.isActive && n != null ? GreenovaColors.water : GreenovaColors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// HISTORIQUE
// =====================================================================

class _HistoryTab extends StatefulWidget {
  const _HistoryTab();

  @override
  State<_HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<_HistoryTab> {
  String? _plot;
  String? _crop;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<IrrigationProvider>();
    if (_plot != null && !p.plotNames.contains(_plot)) _plot = null;
    if (_crop != null && !p.cropNames.contains(_crop)) _crop = null;
    final records = p.history(plotName: _plot, cropName: _crop);
    final litres = records.fold<double>(0, (s, r) => s + r.waterLitres);
    final minutes = records.fold<int>(0, (s, r) => s + r.durationMinutes);

    if (p.records.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: const [
          EmptyState(
            icon: Icons.history_rounded,
            title: 'Historique vide',
            message: "Chaque arrosage noté (depuis le planning ou avec « Noter un arrosage ») apparaît ici, par parcelle et par culture.",
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: [
        _FilterRow(
          label: 'Parcelle',
          values: p.plotNames,
          selected: _plot,
          keyPrefix: 'filter_plot',
          onSelected: (v) => setState(() => _plot = v),
        ),
        if (p.cropNames.isNotEmpty)
          _FilterRow(
            label: 'Culture',
            values: p.cropNames,
            selected: _crop,
            keyPrefix: 'filter_crop',
            onSelected: (v) => setState(() => _crop = v),
          ),
        const SizedBox(height: 10),
        WaterHeader(
          child: Row(
            children: [
              _HeaderStat(label: 'Arrosages', value: '${records.length}'),
              const SizedBox(width: 10),
              _HeaderStat(label: 'Eau', value: formatLitres(litres)),
              const SizedBox(width: 10),
              _HeaderStat(label: 'Durée', value: formatMinutes(minutes)),
            ],
          ),
        ),
        if (_plot == null) ...[
          const SizedBox(height: 22),
          const SectionLabel('Eau par parcelle'),
          _PlotBars(summaries: p.plotSummaries(cropName: _crop)),
        ],
        const SizedBox(height: 22),
        SectionLabel('Journal', trailing: Text(
          '${records.length} entrée${records.length > 1 ? 's' : ''}',
          style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
        )),
        if (records.isEmpty)
          const Text('Aucun arrosage pour ce filtre.', style: TextStyle(color: GreenovaColors.inkMuted)),
        for (final r in records) _RecordTile(record: r, schedule: p.scheduleById(r.scheduleId), now: p.now),
      ],
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.label, required this.values, required this.selected, required this.onSelected, required this.keyPrefix});

  final String label;
  final List<String> values;
  final String? selected;
  final ValueChanged<String?> onSelected;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: GreenovaColors.inkMuted)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: ChoiceChip(
              key: Key('${keyPrefix}_all'),
              label: const Text('Toutes'),
              selected: selected == null,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final v in values)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ChoiceChip(
                key: Key('${keyPrefix}_$v'),
                label: Text(v),
                selected: selected == v,
                onSelected: (_) => onSelected(selected == v ? null : v),
              ),
            ),
        ],
      ),
    );
  }
}

class _PlotBars extends StatelessWidget {
  const _PlotBars({required this.summaries});

  final List<PlotWaterSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final max = summaries.isEmpty ? 1.0 : summaries.first.litres;
    return LeafCard(
      child: Column(
        children: [
          for (final s in summaries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 92,
                    child: Text(s.plotName, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: max <= 0 ? 0 : s.litres / max,
                        minHeight: 10,
                        backgroundColor: GreenovaColors.parchment,
                        color: GreenovaColors.water,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 84,
                    child: Text(
                      '${formatLitres(s.litres)} · ${s.count}×',
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({required this.record, required this.schedule, required this.now});

  final IrrigationRecord record;
  final IrrigationSchedule? schedule;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final r = record;
    final s = schedule;
    String? distance;
    if (r.hasLocation && s != null && s.hasPlotLocation) {
      final d = distanceMeters(GeoPoint(r.latitude!, r.longitude!), GeoPoint(s.plotLatitude!, s.plotLongitude!));
      distance = 'Saisi à ${formatDistance(d)}';
    }
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: LeafCard(
        onTap: () => openRecordForm(context, r, isNew: false),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    r.cropName.isEmpty ? r.plotName : '${r.plotName} · ${r.cropName}',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                Text(
                  '${frRelativeDay(r.performedAt, now)}, ${frTime(r.performedAt)}',
                  style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 10,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                InfoLine(icon: Icons.timer_outlined, text: formatMinutes(r.durationMinutes)),
                InfoLine(icon: Icons.water_drop_outlined, text: formatLitres(r.waterLitres)),
                Pill(label: 'Sol ${r.soilCondition.label.toLowerCase()}', foreground: GreenovaColors.soil, background: GreenovaColors.parchment),
                if (r.weather != null)
                  Pill(label: r.weather!.label, foreground: GreenovaColors.forest, background: GreenovaColors.sage),
                if (s == null && r.scheduleId == null)
                  const Pill(label: 'Hors planning', foreground: GreenovaColors.terracotta, background: GreenovaColors.wheatLight),
                if (distance != null) InfoLine(icon: Icons.my_location_rounded, text: distance, color: GreenovaColors.leaf)
                else if (r.hasLocation) const InfoLine(icon: Icons.my_location_rounded, text: 'Position GPS', color: GreenovaColors.leaf),
              ],
            ),
            if (r.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(r.notes, style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: GreenovaColors.ink)),
            ],
          ],
        ),
      ),
    );
  }
}
