import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/motif.dart';

class MotifCatalog {
  MotifCatalog._();

  static const List<StateHeritageInfo> stateHeritages = [
    StateHeritageInfo(
      stateName: 'Tamil Nadu',
      tagline: 'Dawn Kolam Geometry & Temple Bronzes',
      culturalSummary:
          'Home to the sacred morning threshold art of Pulli and Sikku Kolam, where rice-flour geometry welcomes guests and nourishes small creatures.',
      signatureArtForms: ['Sikku Kolam', 'Pulli Lotus Kolam', 'Tanjore Gold Craft'],
      traditionalColours: ['Rice-Flour White', 'Kaavi Terracotta', 'Temple Gold'],
      accentColor: AppColors.terracotta,
    ),
    StateHeritageInfo(
      stateName: 'Kerala',
      tagline: 'Onam Athapookkalam & Kasavu Borders',
      culturalSummary:
          'Famous for vibrant concentric flower-petal carpets (Athapookkalam) laid during Onam and serene ivory-and-gold Kasavu handloom borders.',
      signatureArtForms: ['Athapookkalam', 'Kasavu Temple Border', 'Mural Painting'],
      traditionalColours: ['Marigold Gold', 'Kasavu Cream', 'Vermilion', 'Leaf Green'],
      accentColor: AppColors.heritageGreen,
    ),
    StateHeritageInfo(
      stateName: 'Karnataka',
      tagline: 'Chittara Rice-Paste & Kasuti Embroidery',
      culturalSummary:
          'Malnad women paint intricate geometric Chittara murals on red mud walls, while Dharwad artisans stitch symmetrical Kasuti temple spires.',
      signatureArtForms: ['Chittara Wall Art', 'Mysore Kasuti', 'Hampi Stone Relief'],
      traditionalColours: ['Geru Red Clay', 'Rice Ivory', 'Mustard Yellow'],
      accentColor: AppColors.maroon,
    ),
    StateHeritageInfo(
      stateName: 'Andhra Pradesh',
      tagline: 'Sankranti Muggulu & Kalamkari Scrolls',
      culturalSummary:
          'Celebrated for festive Sankranti Muggulu chariots and hand-painted Srikalahasti Kalamkari textiles dyed with natural indigo and madder root.',
      signatureArtForms: ['Kalamkari Twin Boteh', 'Sankranti Muggulu', 'Kondapalli Folk'],
      traditionalColours: ['Indigo Blue', 'Madder Maroon', 'Ochre Gold'],
      accentColor: Color(0xFF1C355E),
    ),
    StateHeritageInfo(
      stateName: 'Rajasthan',
      tagline: 'Mandana Chalk Art & Jaipur Block Prints',
      culturalSummary:
          'Courtyard Mandana geometry in chalk and geru protects thresholds, while Sanganer and Bagru artisans carve floral woodblock motifs.',
      signatureArtForms: ['Mandana Peacock', 'Jaipur Block Print', 'Pichwai Lotus'],
      traditionalColours: ['Chalk White', 'Geru Terracotta', 'Saffron', 'Indigo'],
      accentColor: AppColors.terracottaDark,
    ),
    StateHeritageInfo(
      stateName: 'Gujarat',
      tagline: 'Patan Patola Ikat & Kutch Lippan Mirrors',
      culturalSummary:
          'Patan double-ikat Patola weavers align geometric grids thread by thread, while Kutch artisans sculpt shimmering Lippan mud-and-mirror mandalas.',
      signatureArtForms: ['Patola Navratna', 'Kutch Lippan Mandala', 'Rogan Art'],
      traditionalColours: ['Crimson Maroon', 'Emerald Green', 'Turmeric Gold', 'Mirror White'],
      accentColor: AppColors.goldDeep,
    ),
    StateHeritageInfo(
      stateName: 'Maharashtra',
      tagline: 'Warli Tribal Storytelling & Diwali Rangoli',
      culturalSummary:
          'Adivasi Warli artists express village harmony using circles, triangles, and lines in rice paste, alongside colourful festive Rangoli.',
      signatureArtForms: ['Warli Tarpa Dance', 'Warli Sacred Tree', 'Diwali Rangoli'],
      traditionalColours: ['Rice Paste White', 'Geru Clay', 'Turmeric & Kumkum'],
      accentColor: Color(0xFF9C4227),
    ),
    StateHeritageInfo(
      stateName: 'Bihar',
      tagline: 'Mithila Madhubani Double-Line Folk Art',
      culturalSummary:
          'Originating in Mithila households, Madhubani fills every inch of paper or mud wall with twin fish, radiant suns, and intricate kachni hatching.',
      signatureArtForms: ['Madhubani Twin Fish', 'Surya Mandala', 'Kohbar Lotus'],
      traditionalColours: ['Vermilion Red', 'Turmeric Yellow', 'Indigo', 'Lampblack'],
      accentColor: Color(0xFFD9381E),
    ),
    StateHeritageInfo(
      stateName: 'Madhya Pradesh',
      tagline: 'Gond Dotted Nature & Tree of Life',
      culturalSummary:
          'Pradhan Gond painters bring forests, birds, and sacred trees alive through rhythmic dots, waves, and nature-inspired pigments.',
      signatureArtForms: ['Gond Tree of Life', 'Digna Wall Patterns', 'Bagh Print'],
      traditionalColours: ['Forest Green', 'Earth Terracotta', 'Ochre Gold'],
      accentColor: AppColors.heritageGreen,
    ),
    StateHeritageInfo(
      stateName: 'Uttarakhand',
      tagline: 'Himalayan Aipan Ritual Geometry',
      culturalSummary:
          'In the Kumaon hills, women paint crisp white rice-paste stars and stepped Vasudhara borders onto rich terracotta chowki altars.',
      signatureArtForms: ['Aipan Chowki', 'Vasudhara Borders'],
      traditionalColours: ['Bisvar White', 'Geru Red Ochre'],
      accentColor: Color(0xFF9C2E1E),
    ),
    StateHeritageInfo(
      stateName: 'Jammu & Kashmir',
      tagline: 'Kashmiri Kairi & Pashmina Boteh',
      culturalSummary:
          'Master Kani shawl weavers refined the curved Kairi (mango/boteh) motif into an emblem of Kashmiri textile artistry.',
      signatureArtForms: ['Kashmiri Kairi Paisley', 'Sozni Embroidery'],
      traditionalColours: ['Kani Maroon', 'Saffron Gold', 'Chinar Green'],
      accentColor: AppColors.maroonDeep,
    ),
    StateHeritageInfo(
      stateName: 'West Bengal',
      tagline: 'Alpona Rice-Paste Spirals',
      culturalSummary:
          'Flowing freehand Alpona motifs trace conch shells, paddy stalks, and lotus vines during harvest festivals and Saraswati Puja.',
      signatureArtForms: ['Bengal Alpona Spiral', 'Kantha Stitch'],
      traditionalColours: ['Pithuli White', 'Terracotta', 'Turmeric Gold'],
      accentColor: AppColors.terracotta,
    ),
  ];

  static const List<CulturalMotif> motifs = [
    // TAMIL NADU
    CulturalMotif(
      id: 'kolam_sikku',
      name: 'Sikku Kolam (Chikku Knot)',
      localName: 'சிக்குக் கோலம்',
      category: MotifCategory.kolam,
      artStyle: 'Pulli & Knot Geometry',
      culture: 'Tamil Heritage',
      state: 'Tamil Nadu',
      region: 'Tamil Nadu, South India',
      originEra: 'Sangam & Chola Era (1000+ years)',
      culturalBackground:
          'Drawn every dawn at the threshold of Tamil homes using coarse rice flour, Sikku Kolam weaves unbroken curving loops around a precise grid of dots (pulli).',
      historicalMeaning:
          'Historically symbolizes cosmic continuity and hospitality—an unbroken loop invites peace while feeding ants and birds as daily dharma.',
      traditionalUsage:
          'Daily morning welcome at home entrances, temple courtyards, and during the sacred winter month of Margazhi.',
      symbolicMeaning:
          'Infinite loops express harmony, resilience, and unbroken connection with nature.',
      beginnerExplanation:
          'Place a square or diamond grid of dots first, then glide smooth loops around each dot without sharp corners until every line closes.',
      drawingSteps: [
        'Place a symmetrical 3-5-3 or 5x5 pulli (dot) grid.',
        'Begin from the outer edge and curve smoothly around each dot.',
        'Keep lines flowing continuously until every loop closes.',
      ],
      funFacts: [
        'Computer scientists study Sikku Kolams as real-world examples of Eulerian graphs and knot theory.',
        'Using raw rice flour feeds small insects outside the doorway each morning.',
      ],
      artworkType: MotifArtworkType.sikkuKolam,
      palette: [Color(0xFFFFFFFF), AppColors.terracotta, AppColors.gold],
      traditionalColourNames: ['Rice-Flour White', 'Kaavi Red', 'Turmeric Gold'],
      colourFilterTags: ['White', 'Red', 'Gold'],
      cardBgColor: Color(0xFF8C3220),
      studioTemplateId: 'kolamGrid',
      defaultSymmetry: 4,
    ),
    CulturalMotif(
      id: 'kolam_pulli_lotus',
      name: 'Margazhi Lotus Pulli Kolam',
      localName: 'தாமரை கோலம்',
      category: MotifCategory.kolam,
      artStyle: 'Symmetrical Threshold Art',
      culture: 'Tamil Heritage',
      state: 'Tamil Nadu',
      region: 'Tamil Nadu & Puducherry',
      originEra: 'Classical Temple & Courtyard Tradition',
      culturalBackground:
          'Combining dot-matrix symmetry with eight-petaled lotus geometry, this Kolam celebrates auspicious mornings and Pongal harvest.',
      historicalMeaning:
          'The blooming eight-petal padma honors dawn renewal and sacred abundance in South Indian temple architecture.',
      traditionalUsage:
          'Pongal celebrations, Friday prayers, weddings, and Margazhi street festivities.',
      symbolicMeaning:
          'The blooming lotus stands for purity, hospitality, and auspicious beginnings.',
      beginnerExplanation:
          'Mark a central dot and 8 radial guide dots, then connect pointed petals outward framed by a terracotta border.',
      drawingSteps: [
        'Mark a central bindu dot and 8 radial guide dots.',
        'Draw 8 symmetrical lotus petals around the center.',
        'Outline the outer boundary with kaavi terracotta red.',
      ],
      funFacts: [
        'During Margazhi, entire streets in Mylapore transform into open-air Kolam galleries.',
      ],
      artworkType: MotifArtworkType.pulliLotusKolam,
      palette: [Color(0xFFFDF6EC), AppColors.maroon, AppColors.gold],
      traditionalColourNames: ['Ivory Chalk', 'Kaavi Maroon', 'Sacred Gold'],
      colourFilterTags: ['White', 'Red', 'Gold'],
      cardBgColor: Color(0xFF5E161D),
      studioTemplateId: 'kolamGrid',
      defaultSymmetry: 8,
    ),

    // KERALA
    CulturalMotif(
      id: 'kerala_athapookkalam',
      name: 'Onam Athapookkalam',
      localName: 'അത്തപ്പൂക്കളം',
      category: MotifCategory.rangoli,
      artStyle: 'Concentric Floral Rangoli',
      culture: 'Malayali Heritage',
      state: 'Kerala',
      region: 'Kerala, Southwest India',
      originEra: 'Centuries-old Onam Harvest Tradition',
      culturalBackground:
          'Laid fresh every morning for ten days leading up to Thiruvonam, Athapookkalam arranges marigold, hibiscus, ixora, and tulsi petals into concentric radial rings.',
      historicalMeaning:
          'Celebrates the mythical annual homecoming of generous King Mahabali and Kerala’s lush monsoon-to-harvest abundance.',
      traditionalUsage:
          'Onam festival courtyards, school cultural celebrations, and community floral competitions.',
      symbolicMeaning:
          'Expanding floral rings represent community unity, nature’s bounty, and joyful welcome.',
      beginnerExplanation:
          'Draw 4 concentric circles from a small center dot, then fill each ring with alternating marigold gold, vermilion, and leaf-green petals.',
      drawingSteps: [
        'Draw 3 to 4 concentric guide circles around a center lamp spot.',
        'Divide rings into 8 or 12 neat wedges.',
        'Fill alternating wedges with warm gold, crimson, and emerald hues.',
      ],
      funFacts: [
        'Traditionally, each day of the 10-day Atham countdown adds one new ring and flower variety to the Pookkalam!',
      ],
      artworkType: MotifArtworkType.athapookkalam,
      palette: [
        AppColors.gold,
        Color(0xFFD9381E),
        AppColors.heritageGreen,
        AppColors.cream,
      ],
      traditionalColourNames: ['Marigold Gold', 'Chethi Red', 'Tulsi Green', 'Thumba White'],
      colourFilterTags: ['Gold', 'Red', 'Green', 'White'],
      cardBgColor: Color(0xFF234D2C),
      studioTemplateId: 'rangoliLotus',
      defaultSymmetry: 12,
    ),
    CulturalMotif(
      id: 'kerala_kasavu',
      name: 'Kasavu Temple Border',
      localName: 'കസവ് കര',
      category: MotifCategory.tribal,
      artStyle: 'Handloom Textile Geometry',
      culture: 'Kerala Handloom Craft',
      state: 'Kerala',
      region: 'Balaramapuram & Kuthampully, Kerala',
      originEra: '18th–19th Century Travancore Looms',
      culturalBackground:
          'Woven on unbleached ivory cotton with luminous golden zari (kasavu) bands and miniature temple-spire triangles (rekku).',
      historicalMeaning:
          'Reflects Kerala’s timeless aesthetic of serene simplicity elevated by pure gold border geometry.',
      traditionalUsage:
          'Onam Mundu and Settu Saree, temple festival attire, and classical Mohiniyattam costumes.',
      symbolicMeaning:
          'The ivory field signifies calm purity while gold temple borders honor sacred architecture.',
      beginnerExplanation:
          'Use a warm cream background, draw two parallel gold bands, and line the edge with crisp repeating temple triangles.',
      drawingSteps: [
        'Place two parallel golden horizontal bands.',
        'Add crisp triangular temple peaks along the inner edge.',
        'Accent with small diamond motifs in maroon or emerald.',
      ],
      funFacts: [
        'Balaramapuram Kasavu weaving uses traditional pit looms that create soft, breathable fabric ideal for tropical climates.',
      ],
      artworkType: MotifArtworkType.kasavuBorder,
      palette: [AppColors.gold, AppColors.maroon, AppColors.heritageGreen],
      traditionalColourNames: ['Zari Gold', 'Kasavu Cream', 'Temple Maroon'],
      colourFilterTags: ['Gold', 'White', 'Red'],
      cardBgColor: Color(0xFFFAF3E3),
      studioTemplateId: 'warliFrame',
      defaultSymmetry: 2,
    ),

    // KARNATAKA
    CulturalMotif(
      id: 'karnataka_chittara',
      name: 'Malnad Chittara Lattice',
      localName: 'ಚಿತ್ತಾರ',
      category: MotifCategory.tribal,
      artStyle: 'Tribal Geometric Wall Art',
      culture: 'Deevaru Community Heritage',
      state: 'Karnataka',
      region: 'Sagara & Shimoga, Karnataka',
      originEra: 'Indigenous Malnad Forest Tradition',
      culturalBackground:
          'Painted by Deevaru women using ground rice paste on red-earth mud walls with frayed date-palm twigs, Chittara combines diamond ladders and paddy fields.',
      historicalMeaning:
          'Created for weddings and Deepavali to invoke good harvest, ancestral blessings, and geometric harmony.',
      traditionalUsage:
          'House threshold walls, wedding canopies, and contemporary eco-craft panels.',
      symbolicMeaning:
          'Interlocking diamonds symbolize paddy fields, community strength, and sacred ladders.',
      beginnerExplanation:
          'Draw nested square frames on terracotta red, fill them with diagonal diamond lattices, and dot every diamond center.',
      drawingSteps: [
        'Draw a central diamond inside nested square frames.',
        'Cross diagonal lines evenly to build a crisp lattice.',
        'Place small white dots inside each diamond cell.',
      ],
      funFacts: [
        'Natural Chittara yellow comes from roasted turmeric or gurige seeds, and black comes from charred rice.',
      ],
      artworkType: MotifArtworkType.chittaraMotif,
      palette: [Color(0xFFFAF6EE), AppColors.gold, AppColors.terracottaDark],
      traditionalColourNames: ['Rice-Paste White', 'Turmeric Yellow', 'Red Clay'],
      colourFilterTags: ['White', 'Gold', 'Red'],
      cardBgColor: Color(0xFF8E311D),
      studioTemplateId: 'warliFrame',
      defaultSymmetry: 4,
    ),
    CulturalMotif(
      id: 'karnataka_kasuti',
      name: 'Dharwad Kasuti Gopura',
      localName: 'ಕಸೂತಿ ಗೋಪುರ',
      category: MotifCategory.mandala,
      artStyle: 'Counted-Thread Embroidery',
      culture: 'North Karnataka Heritage',
      state: 'Karnataka',
      region: 'Dharwad & Hubballi, Karnataka',
      originEra: 'Chalukya Era (7th–12th Century)',
      culturalBackground:
          'Kasuti ("kai" hand + "suti" cotton thread) counts warp and weft threads without knots to stitch miniature temple gopuras, chariots, and tulsi shrines.',
      historicalMeaning:
          'Inspired directly by Chalukyan stone temple towers across Badami, Aihole, and Pattadakal.',
      traditionalUsage:
          'Ilkal silk sarees, bridal blouses, and heirloom handloom borders.',
      symbolicMeaning:
          'Stepped temple pyramids symbolize spiritual ascent and architectural precision.',
      beginnerExplanation:
          'Build a stepped pyramid of tiny cross-stitches or squares narrowing toward a pinnacle, mirrored across four sides.',
      drawingSteps: [
        'Start with a wide horizontal base line.',
        'Stack shorter stepped bars upward like a temple tower.',
        'Mirror the tower cleanly across 4 axes.',
      ],
      funFacts: [
        'Authentic Kasuti stitches look identical on both the front and reverse sides of the fabric!',
      ],
      artworkType: MotifArtworkType.kasutiGopura,
      palette: [AppColors.maroon, AppColors.gold, Color(0xFF1C355E)],
      traditionalColourNames: ['Ilkal Maroon', 'Zari Gold', 'Peacock Blue'],
      colourFilterTags: ['Red', 'Gold', 'Blue'],
      cardBgColor: Color(0xFFF6EAD7),
      studioTemplateId: 'kolamGrid',
      defaultSymmetry: 4,
    ),

    // ANDHRA PRADESH
    CulturalMotif(
      id: 'andhra_kalamkari',
      name: 'Kalamkari Twin Boteh',
      localName: 'కలంకారీ కైరీ',
      category: MotifCategory.paisley,
      artStyle: 'Hand-Painted Kalamkari Textile',
      culture: 'Andhra Kalamkari Heritage',
      state: 'Andhra Pradesh',
      region: 'Srikalahasti & Machilipatnam, Andhra Pradesh',
      originEra: '17th Century Temple Cloth Tradition',
      culturalBackground:
          'Drawn with a bamboo pen (kalam) using natural indigo, madder root, and myrobalan dyes, Kalamkari boteh motifs weave lush vines inside symmetrical mango curves.',
      historicalMeaning:
          'Preserves epic temple narratives and Persian-influenced Mughal floral geometry fused into South Indian craft.',
      traditionalUsage:
          'Temple hangings, wall scrolls, handloom dupattas, and ceremonial canopies.',
      symbolicMeaning:
          'Celebrates interconnectedness between flora, earth pigments, and patient handcraft.',
      beginnerExplanation:
          'Mirror two paisley shapes facing each other like a graceful archway, then fill them with lotus buds and delicate leaf veins.',
      drawingSteps: [
        'Place two mirrored paisley curves side by side.',
        'Connect their bases with a central lotus bud.',
        'Add fine hatching lines and leaf accents inside.',
      ],
      funFacts: [
        'Authentic Kalamkari cloth undergoes up to 23 natural washing, milk-soaking, and dyeing steps.',
      ],
      artworkType: MotifArtworkType.kalamkariBoteh,
      palette: [Color(0xFF1C355E), AppColors.maroon, AppColors.gold],
      traditionalColourNames: ['Indigo Blue', 'Madder Maroon', 'Myrobalan Ochre'],
      colourFilterTags: ['Blue', 'Red', 'Gold'],
      cardBgColor: Color(0xFFF3E6D0),
      studioTemplateId: 'paisleyBoteh',
      defaultSymmetry: 2,
    ),
    CulturalMotif(
      id: 'andhra_muggulu',
      name: 'Sankranti Ratham Muggulu',
      localName: 'సంక్రాంతి ముగ్గులు',
      category: MotifCategory.kolam,
      artStyle: 'Festive Limestone Floor Art',
      culture: 'Telugu Sankranti Tradition',
      state: 'Andhra Pradesh',
      region: 'Coastal & Rayalaseema, Andhra Pradesh',
      originEra: 'Classical Telugu Harvest Tradition',
      culturalBackground:
          'During Makara Sankranti, Telugu courtyards bloom with Muggulu drawn in white limestone powder (muggu pindi) and bright gobbemmalu floral accents.',
      historicalMeaning:
          'Marks the sun’s northward journey (Uttarayana) with solar wheels and auspicious chariot geometry.',
      traditionalUsage:
          'Sankranti mornings, Bhogi bonfires, and Kanuma celebrations.',
      symbolicMeaning:
          'Solar wheels and symmetrical knots invite prosperity and seasonal gratitude.',
      beginnerExplanation:
          'Draw a bright 8-spoked solar wheel at the center, then frame it with crisp symmetrical stepped corners.',
      drawingSteps: [
        'Draw a central wheel with 8 radiating spokes.',
        'Frame the wheel in a rotated diamond border.',
        'Add marigold and turmeric dot accents around the edge.',
      ],
      funFacts: [
        'Families place small cow-dung gobbemmalu adorned with marigold flowers and turmeric right at the center of the Muggu!',
      ],
      artworkType: MotifArtworkType.mugguluChariot,
      palette: [Color(0xFFFFFFFF), AppColors.gold, AppColors.terracotta],
      traditionalColourNames: ['Muggu White', 'Pasupu Yellow', 'Kumkum Red'],
      colourFilterTags: ['White', 'Gold', 'Red'],
      cardBgColor: Color(0xFF7B1E26),
      studioTemplateId: 'kolamGrid',
      defaultSymmetry: 8,
    ),

    // RAJASTHAN
    CulturalMotif(
      id: 'rajasthan_mandana',
      name: 'Rajasthani Mandana Peacock',
      localName: 'मांडणा मोर',
      category: MotifCategory.tribal,
      artStyle: 'Courtyard Chalk & Geru Art',
      culture: 'Rajasthani Folk Heritage',
      state: 'Rajasthan',
      region: 'Hadoti, Mewar & Shekhawati, Rajasthan',
      originEra: 'Ancient Rural Wall & Floor Tradition',
      culturalBackground:
          'Painted with white chalk solution (kharia) on red clay (geru) floors, Mandana features crisp geometric peacocks, stars, and protective auspicious gates.',
      historicalMeaning:
          'Derived from "Mandan" (to adorn), Mandana walls are believed to ward off misfortune and celebrate monsoons and weddings.',
      traditionalUsage:
          'Diwali, Makar Sankranti, Teej, and newly plastered village courtyards.',
      symbolicMeaning:
          'The peacock heralds monsoon rains, grace, and celebratory joy.',
      beginnerExplanation:
          'Start with a central octagonal star, add sweeping fan-like tail crests, and border it with neat dashed lines and triangles.',
      drawingSteps: [
        'Draw a central 8-point geometric star.',
        'Add symmetrical scalloped peacock feather arcs.',
        'Dot every tip with crisp chalk white.',
      ],
      funFacts: [
        'Artists traditionally used a cotton tuft wrapped around a twig or their fingertips to paint Mandana.',
      ],
      artworkType: MotifArtworkType.mandanaPeacock,
      palette: [Color(0xFFFAF6EE), AppColors.gold, AppColors.terracotta],
      traditionalColourNames: ['Kharia Chalk White', 'Geru Terracotta', 'Turmeric Gold'],
      colourFilterTags: ['White', 'Red', 'Gold'],
      cardBgColor: Color(0xFF9E3F1E),
      studioTemplateId: 'mandalaSacred',
      defaultSymmetry: 8,
    ),
    CulturalMotif(
      id: 'rajasthan_blockprint',
      name: 'Sanganer Block Print Buta',
      localName: 'सांगानेरी बूटा',
      category: MotifCategory.paisley,
      artStyle: 'Hand-Carved Woodblock Print',
      culture: 'Jaipur Chhipa Textile Craft',
      state: 'Rajasthan',
      region: 'Sanganer & Bagru, Rajasthan',
      originEra: '16th–18th Century Royal Textile Guilds',
      culturalBackground:
          'Chhipa printers stamp hand-carved teakwood blocks dipped in natural pomegranate, madder, and indigo dyes onto crisp white cotton.',
      historicalMeaning:
          'Reflects royal Rajasthani court gardens—delicate symmetrical wildflowers enclosed in floral arches.',
      traditionalUsage:
          'Cotton kurtas, summer quilts (razai), table linens, and heirloom bedspreads.',
      symbolicMeaning:
          'Blooming sprigs symbolize desert oasis vitality and refined craftsmanship.',
      beginnerExplanation:
          'Draw a tall central stem with 5 symmetrical rosette flowers and curling leaves mirrored left and right.',
      drawingSteps: [
        'Sketch a central vertical vine inside a pointed arch.',
        'Stamp symmetrical 5-petal rosettes along each branch.',
        'Outline leaves in soft indigo and terracotta.',
      ],
      funFacts: [
        'A single multi-color Sanganeri floral motif requires 3 to 5 separate wooden blocks aligned purely by eye!',
      ],
      artworkType: MotifArtworkType.jaipurBlockPrint,
      palette: [AppColors.maroon, AppColors.heritageGreen, Color(0xFF1C355E)],
      traditionalColourNames: ['Madder Red', 'Myrobalan Green', 'Indigo'],
      colourFilterTags: ['Red', 'Green', 'Blue'],
      cardBgColor: Color(0xFFFDF8F0),
      studioTemplateId: 'paisleyBoteh',
      defaultSymmetry: 2,
    ),

    // GUJARAT
    CulturalMotif(
      id: 'gujarat_patola',
      name: 'Patan Patola Navratna',
      localName: 'પાટણ પટોળા',
      category: MotifCategory.mandala,
      artStyle: 'Double-Ikat Silk Geometry',
      culture: 'Salvi Patola Heritage',
      state: 'Gujarat',
      region: 'Patan, North Gujarat',
      originEra: '12th Century Solanki Dynasty',
      culturalBackground:
          'In double-ikat Patola, both warp and weft silk threads are tie-dyed BEFORE weaving so crisp stepped diamonds, flowers, and parrots align perfectly.',
      historicalMeaning:
          'Once worn exclusively by royalty and sacred ceremonies, Navratna ("Nine Gems") patterns showcase supreme mathematical precision.',
      traditionalUsage:
          'Bridal heirlooms, temple offerings, and museum textile collections.',
      symbolicMeaning:
          'Stepped jewel squares represent auspicious prosperity and enduring craftsmanship.',
      beginnerExplanation:
          'Arrange 9 diamond jewels in a 3x3 grid with bold red, emerald green, and saffron gold borders.',
      drawingSteps: [
        'Draw a central stepped diamond square.',
        'Surround it with 8 smaller jewel diamonds.',
        'Frame everything in crimson and gold stepped borders.',
      ],
      funFacts: [
        'A single genuine Patan Patola saree can take 6 months to over a year for two master weavers to complete.',
      ],
      artworkType: MotifArtworkType.patolaNavratna,
      palette: [
        AppColors.maroon,
        AppColors.heritageGreen,
        AppColors.gold,
        Color(0xFFFFFFFF),
      ],
      traditionalColourNames: ['Patola Crimson', 'Emerald Green', 'Saffron Gold', 'Ivory'],
      colourFilterTags: ['Red', 'Green', 'Gold', 'White'],
      cardBgColor: Color(0xFF541016),
      studioTemplateId: 'madhubaniBorder',
      defaultSymmetry: 4,
    ),
    CulturalMotif(
      id: 'gujarat_lippan',
      name: 'Kutch Lippan Mirror Mandala',
      localName: 'કચ્છી લિપ્પણ',
      category: MotifCategory.mandala,
      artStyle: 'Mud & Mirror Relief Art',
      culture: 'Kutch Pastoral Heritage',
      state: 'Gujarat',
      region: 'Bhuj & Rann of Kutch, Gujarat',
      originEra: 'Centuries-old Bhunga Wall Craft',
      culturalBackground:
          'Artisans mix desert clay and camel dung into delicate raised ribbons studded with sparkling circular mirrors (abhla) that reflect lantern light inside circular mud homes.',
      historicalMeaning:
          'Keeps interiors cool under the Kutch sun while brightening evenings with shimmering geometric stars.',
      traditionalUsage:
          'Traditional circular bhunga huts, festival doorways, and contemporary wall art.',
      symbolicMeaning:
          'Mirrors reflect positive light and shield the home with radiant balance.',
      beginnerExplanation:
          'Build radial clay-white ridges around a central mirror circle, placing shiny diamond and round mirrors along every symmetry line.',
      drawingSteps: [
        'Place a bright central mirror disc.',
        'Radiate 8 raised white ridges with teardrop petals.',
        'Stud mirror diamonds evenly along the outer ring.',
      ],
      funFacts: [
        'Lippan Kaam was originally done purely by hand without rulers—artists measured symmetry using only string and fingers!',
      ],
      artworkType: MotifArtworkType.lippanMandala,
      palette: [Color(0xFFFFFFFF), Color(0xFF9AD1E8), AppColors.gold],
      traditionalColourNames: ['Desert Clay White', 'Mirror Silver', 'Kutch Ochre'],
      colourFilterTags: ['White', 'Blue', 'Gold'],
      cardBgColor: Color(0xFFB45B3A),
      studioTemplateId: 'mandalaSacred',
      defaultSymmetry: 8,
    ),

    // OTHER INDIAN STATES (Maharashtra, Bihar, MP, Uttarakhand, Kashmir, West Bengal)
    CulturalMotif(
      id: 'warli_tarpa',
      name: 'Warli Tarpa Circle Dance',
      localName: 'वारली तारपा नृत्य',
      category: MotifCategory.warli,
      artStyle: 'Tribal Wall Geometry',
      culture: 'Warli Adivasi Heritage',
      state: 'Maharashtra',
      region: 'Palghar & Thane, Maharashtra',
      originEra: 'Neolithic Lineage (c. 2500 BCE)',
      culturalBackground:
          'Painted with white rice paste on red-ochre (geru) mud walls, Warli art tells vivid stories of village life using only circle, triangle, and line.',
      historicalMeaning:
          'Celebrates communal harmony and gratitude after harvest around the traditional wind instrument Tarpa.',
      traditionalUsage:
          'Harvest celebrations, marriage walls (chauk), and folk storytelling.',
      symbolicMeaning:
          'Dancers holding hands in a circle symbolize equality and the endless rhythm of life.',
      beginnerExplanation:
          'Every Warli person is simply two triangles touching at their tips with a circle head and lively bent limbs!',
      drawingSteps: [
        'Set a warm terracotta geru background.',
        'Build dancers using two opposing triangles.',
        'Arrange figures holding hands around a central sun.',
      ],
      funFacts: [
        'Warli artists paint freehand using a chewed bamboo stick dipped in rice paste.',
      ],
      artworkType: MotifArtworkType.warliTarpaDance,
      palette: [Color(0xFFFAF6EE), AppColors.terracottaDark],
      traditionalColourNames: ['Rice-Paste White', 'Geru Terracotta'],
      colourFilterTags: ['White', 'Red'],
      cardBgColor: Color(0xFF9C4227),
      studioTemplateId: 'warliFrame',
      defaultSymmetry: 8,
    ),
    CulturalMotif(
      id: 'madhubani_fish',
      name: 'Mithila Twin Matsya (Fish Pair)',
      localName: 'मधुबनी मत्स्य',
      category: MotifCategory.madhubani,
      artStyle: 'Mithila Double-Line Painting',
      culture: 'Mithila Folk Painting',
      state: 'Bihar',
      region: 'Madhubani & Darbhanga, Bihar',
      originEra: 'Ramayana-Era Mithila Courtyard Tradition',
      culturalBackground:
          'Painted using bamboo twigs and natural dyes, Madhubani fills every gap with double outlines, fine hatching (kachni), and auspicious symbols.',
      historicalMeaning:
          'Created in Kohbar wedding chambers to bless newlyweds with prosperity, fertility, and joyful harmony.',
      traditionalUsage:
          'Wedding murals, festive entrances, and Tussar silk textiles.',
      symbolicMeaning:
          'Twin fish signify good luck, abundance, and flowing vitality.',
      beginnerExplanation:
          'Trace a double outline around two curved fish, then fill their bodies with parallel kachni stripes and bright marigold hues.',
      drawingSteps: [
        'Sketch two graceful fish curves.',
        'Trace a double outline around every contour.',
        'Fill sections with fine parallel hatching and floral dots.',
      ],
      funFacts: [
        'Madhubani includes five distinct sub-styles: Bharni, Kachni, Tantrik, Godna, and Kohbar.',
      ],
      artworkType: MotifArtworkType.madhubaniFishPair,
      palette: [
        Color(0xFFD9381E),
        AppColors.gold,
        Color(0xFF1F4E79),
        AppColors.heritageGreen,
      ],
      traditionalColourNames: ['Vermilion Red', 'Turmeric Gold', 'Indigo', 'Leaf Green'],
      colourFilterTags: ['Red', 'Gold', 'Blue', 'Green'],
      cardBgColor: Color(0xFFFBF1DC),
      studioTemplateId: 'madhubaniBorder',
      defaultSymmetry: 2,
    ),
    CulturalMotif(
      id: 'tribal_gond_tree',
      name: 'Gond Dotted Tree of Life',
      localName: 'गोंड जीवन वृक्ष',
      category: MotifCategory.tribal,
      artStyle: 'Gond Dotted Narrative Art',
      culture: 'Gond Pradhan Heritage',
      state: 'Madhya Pradesh',
      region: 'Mandla & Dindori, Madhya Pradesh',
      originEra: 'Centuries-Old Tribal Wall & Song Tradition',
      culturalBackground:
          'Gond artists energize every leaf, bird, and tree trunk with rhythmic dots, dashes, and wave signatures drawn from oral folk songs.',
      historicalMeaning:
          'Rooted in the belief that "seeing a good image brings good luck," honoring forest ecology and ancestral spirits.',
      traditionalUsage:
          'Digna wall paintings, narrative canvases, and cultural conservation murals.',
      symbolicMeaning:
          'Unites earth roots, forest wildlife, and sky canopy into one living ecosystem.',
      beginnerExplanation:
          'Draw curving branches with rounded leaf pods, then fill each pod with neat rows of dots or wavy stripes.',
      drawingSteps: [
        'Draw a curving tree trunk with mirrored canopies.',
        'Divide the canopy into colorful leaf pods.',
        'Texture each pod with neat rows of dots.',
      ],
      funFacts: [
        'Every Gond artist invents a signature infill pattern—like a personal visual fingerprint.',
      ],
      artworkType: MotifArtworkType.gondTreeOfLife,
      palette: [
        AppColors.heritageGreen,
        AppColors.terracotta,
        AppColors.gold,
        AppColors.maroon,
      ],
      traditionalColourNames: ['Forest Green', 'Earth Terracotta', 'Ochre Gold', 'Maroon'],
      colourFilterTags: ['Green', 'Red', 'Gold'],
      cardBgColor: Color(0xFFF4EDE0),
      studioTemplateId: 'warliFrame',
      defaultSymmetry: 2,
    ),
    CulturalMotif(
      id: 'tribal_aipan',
      name: 'Kumaoni Aipan Chowki',
      localName: 'ऐपण चौकी',
      category: MotifCategory.tribal,
      artStyle: 'Himalayan Ritual Floor Art',
      culture: 'Uttarakhand Kumaoni Heritage',
      state: 'Uttarakhand',
      region: 'Almora & Nainital, Uttarakhand',
      originEra: 'Ancient Himalayan Ritual Tradition',
      culturalBackground:
          'Created with white rice-flour paste (bisvar) over deep terracotta geru clay, Aipan features crisp geometric stars and stepped borders.',
      historicalMeaning:
          'Invokes auspicious protection at home thresholds and prayer altars across Kumaon hills.',
      traditionalUsage:
          'Puja chowki altars, festival doorways, and wedding ceremonies.',
      symbolicMeaning:
          'Interlocking triangles unite energy and stillness in geometric balance.',
      beginnerExplanation:
          'Draw two overlapping triangles (a 6-point star) in crisp white over terracotta red, then frame with nested squares.',
      drawingSteps: [
        'Draw two opposing equilateral triangles for a 6-point star.',
        'Frame the star inside nested square borders.',
        'Add crisp white dots along every corner.',
      ],
      funFacts: [
        'Aipan holds a Geographical Indication (GI) tag celebrating Uttarakhand’s living folk heritage.',
      ],
      artworkType: MotifArtworkType.aipanChowki,
      palette: [Color(0xFFFFFFFF), Color(0xFFA63423)],
      traditionalColourNames: ['Bisvar White', 'Geru Terracotta'],
      colourFilterTags: ['White', 'Red'],
      cardBgColor: Color(0xFF9C2E1E),
      studioTemplateId: 'kolamGrid',
      defaultSymmetry: 6,
    ),
    CulturalMotif(
      id: 'paisley_kashmiri',
      name: 'Kashmiri Kairi (Boteh Paisley)',
      localName: 'कैरी / بادام',
      category: MotifCategory.paisley,
      artStyle: 'Kani Pashmina Textile Art',
      culture: 'Kashmiri Textile Heritage',
      state: 'Jammu & Kashmir',
      region: 'Srinagar & Kashmir Valley',
      originEra: 'Mughal & Kani Shawl Era (16th–18th Century)',
      culturalBackground:
          'Known in India as Kairi (green mango) and in Persian as Boteh, this curved teardrop was masterfully woven into Pashmina Kani shawls.',
      historicalMeaning:
          'Evolved from Mughal botanical motifs into an international symbol of Kashmiri handloom mastery.',
      traditionalUsage:
          'Kashmiri shawls, Banarasi silk sarees, and bridal mehndi.',
      symbolicMeaning:
          'Represents fertility, life force, and graceful floral movement.',
      beginnerExplanation:
          'Draw a large comma-like teardrop curving at the tip, then fill the inside with small floral petals.',
      drawingSteps: [
        'Draw a balanced teardrop with a curled tip.',
        'Add an inner parallel contour.',
        'Fill the core with small rosettes and dots.',
      ],
      funFacts: [
        'The word "Paisley" comes from a town in Scotland that imitated imported Kashmiri shawls in the 1800s.',
      ],
      artworkType: MotifArtworkType.kashmiriPaisley,
      palette: [AppColors.maroon, AppColors.gold, AppColors.heritageGreen],
      traditionalColourNames: ['Kani Maroon', 'Saffron Gold', 'Chinar Green'],
      colourFilterTags: ['Red', 'Gold', 'Green'],
      cardBgColor: Color(0xFFFAF0DF),
      studioTemplateId: 'paisleyBoteh',
      defaultSymmetry: 1,
    ),
    CulturalMotif(
      id: 'rangoli_alpona',
      name: 'Bengal Alpona Spiral',
      localName: 'আলপনা',
      category: MotifCategory.rangoli,
      artStyle: 'Freehand Rice-Paste Art',
      culture: 'Bengali Folk Heritage',
      state: 'West Bengal',
      region: 'Shantiniketan & Kolkata, West Bengal',
      originEra: 'Pre-Vedic Vrata Tradition',
      culturalBackground:
          'Painted freehand with liquid rice paste using a soft cloth, Alpona features lyrical spirals, conch shells, and paddy motifs.',
      historicalMeaning:
          'Originally drawn by women during agricultural rituals and later celebrated as fine art at Kala Bhavana, Shantiniketan.',
      traditionalUsage:
          'Lakshmi Puja, Saraswati Puja, Pohela Boishakh, and wedding seats.',
      symbolicMeaning:
          'Flowing curves invoke abundance, harvest gratitude, and artistic grace.',
      beginnerExplanation:
          'Draw a central 6-petal flower and wrap smooth spiral vines with white pearl dots around it.',
      drawingSteps: [
        'Sketch a central 6-petal medallion.',
        'Add sweeping S-curve spirals around the perimeter.',
        'Dot the outer rim evenly.',
      ],
      funFacts: [
        'Alpona artists use a tiny cloth pad called a "neda" held between two fingers instead of a brush!',
      ],
      artworkType: MotifArtworkType.alponaRangoli,
      palette: [Color(0xFFFFFFFF), AppColors.terracotta, AppColors.gold],
      traditionalColourNames: ['Pithuli White', 'Terracotta', 'Turmeric Gold'],
      colourFilterTags: ['White', 'Red', 'Gold'],
      cardBgColor: Color(0xFF9E3F1E),
      studioTemplateId: 'rangoliLotus',
      defaultSymmetry: 6,
    ),
    CulturalMotif(
      id: 'mandala_lotus',
      name: 'Sacred Lotus Mandala',
      localName: 'पद्म मण्डल',
      category: MotifCategory.mandala,
      artStyle: 'Sacred Radial Geometry',
      culture: 'Pan-Indian & Himalayan Heritage',
      state: 'Himachal Pradesh',
      region: 'Pan-India & Himalayan Regions',
      originEra: 'Vedic & Classical Temple Architecture',
      culturalBackground:
          'Mandala means "sacred circle" in Sanskrit. Concentric rings of lotus petals and geometric gates guide attention inward toward stillness.',
      historicalMeaning:
          'Used across temple ceilings, meditation diagrams (yantras), and stupa domes as a cosmological map.',
      traditionalUsage:
          'Meditation art, temple architecture, and mindfulness workshops.',
      symbolicMeaning:
          'Expresses balance, wholeness, and inner calm.',
      beginnerExplanation:
          'Begin at the center bindu dot and repeat identical petals evenly around 8 or 12 radial slices.',
      drawingSteps: [
        'Mark the center dot and 12 radial spokes.',
        'Layer inner and outer lotus petals evenly.',
        'Finish with a dotted golden rim.',
      ],
      funFacts: [
        'In Tibetan monasteries, monks craft sand mandalas over days and sweep them away to honor impermanence.',
      ],
      artworkType: MotifArtworkType.sacredLotusMandala,
      palette: [
        AppColors.gold,
        AppColors.terracotta,
        AppColors.maroon,
        AppColors.heritageGreen,
      ],
      traditionalColourNames: ['Temple Gold', 'Terracotta', 'Maroon', 'Emerald'],
      colourFilterTags: ['Gold', 'Red', 'Green'],
      cardBgColor: Color(0xFF231814),
      studioTemplateId: 'mandalaSacred',
      defaultSymmetry: 12,
    ),
  ];

  static const List<CulturalLesson> lessons = [
    CulturalLesson(
      id: 'lesson_indian_heritage',
      title: 'Indian Cultural Heritage: Living Threshold & Wall Art',
      topicType: 'Indian Cultural Heritage',
      region: 'Pan-India (North to South)',
      durationLabel: '3 min read',
      summary:
          'Why Indian communities transform floors, mud walls, and textiles into sacred canvases of gratitude and welcome.',
      historicalSignificance:
          'From ancient Sangam poetry mentioning morning Kolam to Sanskrit texts like Chitralakshana, visual motifs have always united art, ecology, and daily life across every Indian state.',
      traditionalApplications: [
        'Daily dawn threshold blessings in Tamil Nadu and Andhra Pradesh',
        'Harvest murals in Maharashtra, Karnataka, and Madhya Pradesh',
        'Festive courtyards during Onam (Kerala) and Diwali (Pan-India)',
      ],
      keyTakeaways: [
        'Natural pigments like rice flour, turmeric, and geru clay keep traditions eco-friendly.',
        'Art is practiced collectively in homes, passing geometry naturally across generations.',
      ],
      interestingFact:
          'In many South Indian households, rice-flour Kolams intentionally feed ants and birds at sunrise!',
      showcaseArtwork: MotifArtworkType.sikkuKolam,
      accentColor: AppColors.terracotta,
      relatedMotifId: 'kolam_sikku',
    ),
    CulturalLesson(
      id: 'lesson_traditional_art_forms',
      title: 'Traditional Art Forms: Floor, Textile & Relief Craft',
      topicType: 'Traditional Art Forms',
      region: 'Kerala, Gujarat, Karnataka & Bihar',
      durationLabel: '4 min read',
      summary:
          'Compare how floor art (Athapookkalam, Aipan), textiles (Patola, Kasavu, Kalamkari), and relief craft (Lippan) share geometric roots.',
      historicalSignificance:
          'Though media vary from flower petals and mud mirrors to double-ikat silk threads, Indian artisans rely on shared modular symmetry—grids, lotus petals, and stepped borders.',
      traditionalApplications: [
        'Onam Athapookkalam floral carpets and Kasavu gold handloom borders',
        'Patan Patola double-ikat silk and Kutch Lippan mud-mirror walls',
        'Srikalahasti Kalamkari bamboo-pen narratives',
      ],
      keyTakeaways: [
        'Counted-thread embroidery like Kasuti mirrors temple gopura geometry.',
        'Double-ikat Patola pre-dyes both warp and weft before a single row is woven.',
      ],
      interestingFact:
          'A single Patan Patola silk saree can take two master weavers more than 6 to 12 months to weave!',
      showcaseArtwork: MotifArtworkType.patolaNavratna,
      accentColor: AppColors.maroon,
      relatedMotifId: 'gujarat_patola',
    ),
    CulturalLesson(
      id: 'lesson_historical_patterns',
      title: 'Historical Patterns: From Neolithic Caves to Silk Routes',
      topicType: 'Historical Patterns',
      region: 'Maharashtra, Kashmir & Rajasthan',
      durationLabel: '3 min read',
      summary:
          'Trace how Warli’s elemental triangle, Kashmiri Kairi paisley, and Rajasthani block prints evolved over centuries.',
      historicalSignificance:
          'Warli painting echoes prehistoric rock-art forms from central India, while the Mughal-era Kashmiri Kairi (boteh) traveled along trade routes to inspire textiles worldwide.',
      traditionalApplications: [
        'Warli Tarpa harvest murals on geru clay walls',
        'Kashmiri Kani Pashmina shawls and Sanganeri woodblock cottons',
        'Rajasthani Mandana protective courtyard chalk art',
      ],
      keyTakeaways: [
        'Three basic shapes—circle, triangle, line—capture full Warli village stories.',
        'Woodblock printers align multiple carved teak blocks purely by eye.',
      ],
      interestingFact:
          'The English word "Paisley" comes from Paisley, Scotland, where looms copied imported Kashmiri Kairi shawls in the 1800s!',
      showcaseArtwork: MotifArtworkType.kashmiriPaisley,
      accentColor: AppColors.heritageGreen,
      relatedMotifId: 'paisley_kashmiri',
    ),
    CulturalLesson(
      id: 'lesson_regional_traditions',
      title: 'Regional Traditions: States, Seasons & Festivals',
      topicType: 'Regional Traditions',
      region: 'All Indian States',
      durationLabel: '4 min read',
      summary:
          'See how seasonal festivals—Margazhi, Onam, Sankranti, Teej, and Chhath—shape each state’s signature motifs.',
      historicalSignificance:
          'Indian motif traditions are tied to harvests, monsoons, and solar transitions, turning calendars into vivid regional celebrations.',
      traditionalApplications: [
        'Tamil Nadu Margazhi Kolam & Andhra Sankranti Muggulu chariots',
        'Kerala Onam 10-day Athapookkalam countdown',
        'Uttarakhand Kumaoni Aipan & Bengal Alpona Vrata rituals',
      ],
      keyTakeaways: [
        'Regional availability shapes materials: rice flour, marigold petals, limestone, or desert clay.',
        'Community participation keeps heritage skills alive among young learners.',
      ],
      interestingFact:
          'In Kerala, each day of the 10-day Onam Atham countdown adds one new concentric flower ring!',
      showcaseArtwork: MotifArtworkType.athapookkalam,
      accentColor: AppColors.goldDeep,
      relatedMotifId: 'kerala_athapookkalam',
    ),
    CulturalLesson(
      id: 'lesson_symbol_meanings',
      title: 'Symbol Meanings & Interesting Cultural Facts',
      topicType: 'Symbol Meanings',
      region: 'Bihar, MP & Himalayas',
      durationLabel: '3 min read',
      summary:
          'Decode the lotus, twin fish, peacock, sun, and bindu—plus surprising mathematical and craft secrets.',
      historicalSignificance:
          'Every traditional motif carries layered meaning: lotus for purity, twin matsya fish for abundance, peacock for monsoon joy, and the mandala bindu for inner stillness.',
      traditionalApplications: [
        'Madhubani Kohbar wedding symbols (twin fish & radiant Surya)',
        'Gond Tree of Life uniting roots, birds, and forest canopy',
        'Sacred Lotus Mandalas for meditation and temple ceilings',
      ],
      keyTakeaways: [
        'Madhubani double outlines and kachni hatching leave zero empty space.',
        'Mandala symmetry uses 4-fold, 8-fold, and 12-fold divisions around the center bindu.',
      ],
      interestingFact:
          'Mathematicians use Kolam grids to study formal picture languages and symmetry groups!',
      showcaseArtwork: MotifArtworkType.madhubaniFishPair,
      accentColor: AppColors.terracottaDark,
      relatedMotifId: 'madhubani_fish',
    ),
  ];

  static CulturalMotif? byId(String id) {
    for (final m in motifs) {
      if (m.id == id) return m;
    }
    return null;
  }

  static List<String> get uniqueStates {
    final set = <String>{'All States'};
    for (final m in motifs) {
      set.add(m.state);
    }
    return set.toList();
  }

  static List<String> get uniqueCultures {
    final set = <String>{'All Cultures'};
    for (final m in motifs) {
      set.add(m.culture);
    }
    return set.toList();
  }

  static List<String> get uniqueArtStyles {
    final set = <String>{'All Art Styles'};
    for (final m in motifs) {
      set.add(m.artStyle);
    }
    return set.toList();
  }

  static List<String> get uniqueColours => const [
        'All Colours',
        'Red',
        'Gold',
        'White',
        'Green',
        'Blue',
      ];
}
