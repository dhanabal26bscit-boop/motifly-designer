import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/motif.dart';
import '../services/app_state.dart';
import '../widgets/motif_card.dart';
import 'motif_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  final AppState appState;

  const ExploreScreen({super.key, required this.appState});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  MotifCategory? _selectedCategory;
  String _selectedState = 'All States';
  String _selectedCulture = 'All Cultures';
  String _selectedArtStyle = 'All Art Styles';
  String _selectedColour = 'All Colours';
  bool _onlyFavourites = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _hasActiveFilters =>
      _selectedCategory != null ||
      _selectedState != 'All States' ||
      _selectedCulture != 'All Cultures' ||
      _selectedArtStyle != 'All Art Styles' ||
      _selectedColour != 'All Colours' ||
      _onlyFavourites ||
      _searchController.text.trim().isNotEmpty;

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _selectedCategory = null;
      _selectedState = 'All States';
      _selectedCulture = 'All Cultures';
      _selectedArtStyle = 'All Art Styles';
      _selectedColour = 'All Colours';
      _onlyFavourites = false;
    });
  }

  List<CulturalMotif> _filteredMotifs() {
    final q = _searchController.text.trim().toLowerCase();
    return MotifCatalog.motifs.where((m) {
      if (_selectedCategory != null && m.category != _selectedCategory) {
        return false;
      }
      if (_selectedState != 'All States' && m.state != _selectedState) {
        return false;
      }
      if (_selectedCulture != 'All Cultures' && m.culture != _selectedCulture) {
        return false;
      }
      if (_selectedArtStyle != 'All Art Styles' &&
          m.artStyle != _selectedArtStyle) {
        return false;
      }
      if (_selectedColour != 'All Colours' &&
          !m.colourFilterTags.contains(_selectedColour)) {
        return false;
      }
      if (_onlyFavourites && !widget.appState.isFavourite(m.id)) {
        return false;
      }
      if (q.isNotEmpty) {
        final haystack =
            '${m.name} ${m.localName} ${m.category.label} ${m.state} ${m.culture} ${m.artStyle} ${m.region} ${m.symbolicMeaning}'
                .toLowerCase();
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  void _openAdvancedFilters() {
    final states = MotifCatalog.uniqueStates;
    final cultures = MotifCatalog.uniqueCultures;
    final styles = MotifCatalog.uniqueArtStyles;
    final colours = MotifCatalog.uniqueColours;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter Cultural Motifs',
                      style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        _resetFilters();
                        Navigator.of(ctx).pop();
                      },
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedState,
                  decoration: const InputDecoration(labelText: 'State'),
                  items: states
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setLocal(() {});
                      setState(() => _selectedState = v);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedCulture,
                  decoration: const InputDecoration(labelText: 'Culture'),
                  items: cultures
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setLocal(() {});
                      setState(() => _selectedCulture = v);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedArtStyle,
                  decoration: const InputDecoration(labelText: 'Art Style'),
                  items: styles
                      .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setLocal(() {});
                      setState(() => _selectedArtStyle = v);
                    }
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Traditional Colour',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: colours.map((col) {
                    return ChoiceChip(
                      label: Text(col),
                      selected: _selectedColour == col,
                      onSelected: (_) {
                        setLocal(() {});
                        setState(() => _selectedColour = col);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final states = MotifCatalog.uniqueStates;

    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final items = _filteredMotifs();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Cultural Motif Library'),
            actions: [
              IconButton(
                tooltip: 'State, Culture, Art Style & Colour Filters',
                icon: const Icon(Icons.tune_rounded),
                onPressed: _openAdvancedFilters,
              ),
              IconButton(
                tooltip: _onlyFavourites
                    ? 'Show all motifs'
                    : 'Filter favourites only',
                icon: Icon(
                  _onlyFavourites
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: _onlyFavourites ? AppColors.maroon : null,
                ),
                onPressed: () {
                  setState(() => _onlyFavourites = !_onlyFavourites);
                },
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search Tamil Nadu, Kerala, Patola, Warli, Kolam...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                ),
              ),
              // Motif Category Filter Chips
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: const Text('All Categories'),
                        selected: _selectedCategory == null,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = null),
                      ),
                    ),
                    ...MotifCategory.values.map((cat) {
                      final selected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat.label),
                          selected: selected,
                          onSelected: (_) => setState(() {
                            _selectedCategory = selected ? null : cat;
                          }),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // State & Colour quick filter row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Icon(
                      Icons.place_rounded,
                      size: 16,
                      color: AppColors.terracotta,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedState,
                          isExpanded: true,
                          isDense: true,
                          items: states
                              .map((s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(
                                      s,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedState = val);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      label: Text(_selectedColour == 'All Colours'
                          ? 'Colour'
                          : _selectedColour),
                      avatar: const Icon(Icons.color_lens_outlined, size: 15),
                      onPressed: _openAdvancedFilters,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${items.length}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.terracotta,
                      ),
                    ),
                  ],
                ),
              ),
              if (_hasActiveFilters)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Active: ${_selectedState != 'All States' ? '$_selectedState • ' : ''}${_selectedArtStyle != 'All Art Styles' ? '$_selectedArtStyle • ' : ''}${_selectedCulture != 'All Cultures' ? _selectedCulture : ''}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _resetFilters,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 6),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.search_off_rounded,
                                size: 48,
                                color: AppColors.inkMuted,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No motifs match those filters',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextButton(
                                onPressed: _resetFilters,
                                child: const Text('Reset All Filters'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final crossCount = constraints.maxWidth > 720
                              ? 4
                              : constraints.maxWidth > 500
                                  ? 3
                                  : 2;
                          return GridView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossCount,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.78,
                            ),
                            itemCount: items.length,
                            itemBuilder: (context, idx) {
                              final motif = items[idx];
                              return MotifCard(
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
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
