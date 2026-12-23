import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/motif.dart';
import '../services/app_state.dart';
import '../widgets/motif_card.dart';
import 'motif_detail_screen.dart';

class RegionalHeritageScreen extends StatefulWidget {
  final AppState appState;

  const RegionalHeritageScreen({super.key, required this.appState});

  @override
  State<RegionalHeritageScreen> createState() => _RegionalHeritageScreenState();
}

class _RegionalHeritageScreenState extends State<RegionalHeritageScreen> {
  String _selectedState = 'All States';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final states = MotifCatalog.stateHeritages;

    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final filteredStates = _selectedState == 'All States'
            ? states
            : states.where((s) => s.stateName == _selectedState).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Regional Heritage'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All States'),
                        selected: _selectedState == 'All States',
                        onSelected: (_) =>
                            setState(() => _selectedState = 'All States'),
                      ),
                    ),
                    ...states.map((s) {
                      final active = _selectedState == s.stateName;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(s.stateName),
                          selected: active,
                          onSelected: (_) => setState(() {
                            _selectedState =
                                active ? 'All States' : s.stateName;
                          }),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ...filteredStates.map((stateInfo) {
                final stateMotifs = MotifCatalog.motifs
                    .where((m) => m.state == stateInfo.stateName)
                    .toList();
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  stateInfo.accentColor.withValues(alpha: 0.16),
                              child: Icon(
                                Icons.temple_hindu_rounded,
                                color: stateInfo.accentColor,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    stateInfo.stateName,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    stateInfo.tagline,
                                    style: TextStyle(
                                      color: stateInfo.accentColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          stateInfo.culturalSummary,
                          style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: stateInfo.traditionalColours
                              .map(
                                (c) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.goldSoft.withValues(
                                      alpha: 0.35,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    c,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        if (stateMotifs.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 200,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: stateMotifs.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 10),
                              itemBuilder: (context, idx) {
                                final CulturalMotif motif = stateMotifs[idx];
                                return SizedBox(
                                  width: 162,
                                  child: MotifCard(
                                    motif: motif,
                                    isFavourite:
                                        widget.appState.isFavourite(motif.id),
                                    onToggleFavourite: () => widget.appState
                                        .toggleFavourite(motif.id),
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => MotifDetailScreen(
                                            motif: motif,
                                            appState: widget.appState,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
