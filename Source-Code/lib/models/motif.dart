import 'package:flutter/material.dart';

enum MotifCategory {
  kolam('Kolam', 'Threshold rice-flour geometry'),
  rangoli('Rangoli', 'Festive floral & courtyard patterns'),
  paisley('Paisley', 'Boteh / Mango curved textile art'),
  mandala('Mandala', 'Sacred cosmic radial geometry'),
  warli('Warli', 'Tribal geometric storytelling'),
  madhubani('Madhubani', 'Double-line Mithila folk art'),
  tribal('Tribal & Folk', 'Regional tribal, textile & mirror craft');

  final String label;
  final String tagline;
  const MotifCategory(this.label, this.tagline);
}

enum MotifArtworkType {
  sikkuKolam,
  pulliLotusKolam,
  athapookkalam,
  kasavuBorder,
  chittaraMotif,
  kasutiGopura,
  mugguluChariot,
  kalamkariBoteh,
  mandanaPeacock,
  jaipurBlockPrint,
  patolaNavratna,
  lippanMandala,
  diwaliRangoli,
  alponaRangoli,
  kashmiriPaisley,
  sacredLotusMandala,
  kalachakraMandala,
  warliTarpaDance,
  warliSacredTree,
  madhubaniFishPair,
  madhubaniSunFace,
  gondTreeOfLife,
  aipanChowki,
  islamicStar,
}

class CulturalMotif {
  final String id;
  final String name;
  final String localName;
  final MotifCategory category;
  final String artStyle;
  final String culture;
  final String state;
  final String region;
  final String originEra;
  final String culturalBackground;
  final String historicalMeaning;
  final String traditionalUsage;
  final String symbolicMeaning;
  final String beginnerExplanation;
  final List<String> drawingSteps;
  final List<String> funFacts;
  final MotifArtworkType artworkType;
  final List<Color> palette;
  final List<String> traditionalColourNames;
  final List<String> colourFilterTags;
  final Color cardBgColor;
  final String studioTemplateId;
  final int defaultSymmetry;

  const CulturalMotif({
    required this.id,
    required this.name,
    required this.localName,
    required this.category,
    required this.artStyle,
    required this.culture,
    required this.state,
    required this.region,
    required this.originEra,
    required this.culturalBackground,
    required this.historicalMeaning,
    required this.traditionalUsage,
    required this.symbolicMeaning,
    required this.beginnerExplanation,
    required this.drawingSteps,
    required this.funFacts,
    required this.artworkType,
    required this.palette,
    required this.traditionalColourNames,
    required this.colourFilterTags,
    required this.cardBgColor,
    required this.studioTemplateId,
    required this.defaultSymmetry,
  });
}

class StateHeritageInfo {
  final String stateName;
  final String tagline;
  final String culturalSummary;
  final List<String> signatureArtForms;
  final List<String> traditionalColours;
  final Color accentColor;

  const StateHeritageInfo({
    required this.stateName,
    required this.tagline,
    required this.culturalSummary,
    required this.signatureArtForms,
    required this.traditionalColours,
    required this.accentColor,
  });
}

class CulturalLesson {
  final String id;
  final String title;
  final String topicType; // Heritage, Art Forms, History, Traditions, Symbols
  final String region;
  final String durationLabel;
  final String summary;
  final String historicalSignificance;
  final List<String> traditionalApplications;
  final List<String> keyTakeaways;
  final String interestingFact;
  final MotifArtworkType showcaseArtwork;
  final Color accentColor;
  final String relatedMotifId;

  const CulturalLesson({
    required this.id,
    required this.title,
    required this.topicType,
    required this.region,
    required this.durationLabel,
    required this.summary,
    required this.historicalSignificance,
    required this.traditionalApplications,
    required this.keyTakeaways,
    required this.interestingFact,
    required this.showcaseArtwork,
    required this.accentColor,
    required this.relatedMotifId,
  });
}
