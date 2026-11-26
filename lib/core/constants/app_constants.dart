import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TroubleshootingEntry {
  const TroubleshootingEntry({
    required this.icon,
    required this.issueKey,
    required this.diagnosisMr,
    required this.actionMr,
  });

  final IconData icon;
  final String issueKey;
  final String diagnosisMr;
  final String actionMr;
}

class AppConstants {
  static const String appName = 'Compost Timer';

  static const List<String> compostTypes = [
    'Aerobic Compost',
    'Anaerobic Compost',
    'Vermicompost',
    'Bokashi Compost',
    'Farm Compost',
    'Mixed Organic Compost',
  ];

  static const List<String> compostMethods = [
    'Pit',
    'Drum',
    'Heap',
    'Vermi Bed',
    'Tank',
    'NADEP',
    'Bokashi',
    'Trench',
  ];

  static const List<String> moistureLevels = ['Low', 'Balanced', 'High'];

  static const List<String> materialCategories = [
    'Carbon source',
    'Nitrogen source',
    'Activator',
    'Moisture source',
    'Bulking agent',
    'Mineral additive',
  ];

  static const List<String> units = [
    'kg',
    'gram',
    'liter',
    'pieces',
    'bundles',
    'bags',
  ];

  static const List<String> moistureTypes = ['Dry', 'Balanced', 'Wet'];

  static const List<String> compostRoles = [
    'Structure',
    'Heat Source',
    'Microbial Booster',
    'Moisture Balance',
    'Air Space',
    'Mineral Support',
  ];

  static const List<String> phaseStatuses = [
    'Pending',
    'In Progress',
    'Completed',
  ];

  static const List<String> qualityOptions = [
    'Premium',
    'Standard',
    'Needs screening',
  ];

  static const List<String> phaseKeys = [
    'Raw Material Collection',
    'Segregation',
    'Mixing and Layering',
    'Fresh Loading',
    'Active Heating',
    'Turning / Aeration',
    'Moisture Adjustment',
    'Cooling',
    'Curing / Maturing',
    'Ready Compost',
  ];

  static const Map<String, String> phaseLocalizationKeys = {
    'Raw Material Collection': 'phase_raw_material_collection',
    'Segregation': 'phase_segregation',
    'Mixing and Layering': 'phase_mixing_layering',
    'Fresh Loading': 'phase_fresh_loading',
    'Active Heating': 'phase_active_heating',
    'Turning / Aeration': 'phase_turning_aeration',
    'Moisture Adjustment': 'phase_moisture_adjustment',
    'Cooling': 'phase_cooling',
    'Curing / Maturing': 'phase_curing_maturing',
    'Ready Compost': 'phase_ready_compost',
  };

  static const Map<String, String> optionLocalizationKeys = {
    'Pit': 'option_pit',
    'Drum': 'option_drum',
    'Heap': 'option_heap',
    'Vermi Bed': 'option_vermi_bed',
    'Tank': 'option_tank',
    'NADEP': 'option_nadep',
    'Bokashi': 'option_bokashi',
    'Trench': 'option_trench',
    'Low': 'level_low',
    'Balanced': 'level_balanced',
    'High': 'level_high',
    'Dry': 'moisture_dry',
    'Wet': 'moisture_wet',
    'Carbon source': 'category_carbon_source',
    'Nitrogen source': 'category_nitrogen_source',
    'Activator': 'category_activator',
    'Moisture source': 'category_moisture_source',
    'Bulking agent': 'category_bulking_agent',
    'Mineral additive': 'category_mineral_additive',
    'Structure': 'role_structure',
    'Heat Source': 'role_heat_source',
    'Microbial Booster': 'role_microbial_booster',
    'Moisture Balance': 'role_moisture_balance',
    'Air Space': 'role_air_space',
    'Mineral Support': 'role_mineral_support',
    'Pending': 'status_pending',
    'In Progress': 'status_in_progress',
    'Completed': 'status_completed',
    'Aerobic Compost': 'type_aerobic',
    'Anaerobic Compost': 'type_anaerobic',
    'Vermicompost': 'type_vermi',
    'Bokashi Compost': 'type_bokashi',
    'Farm Compost': 'type_farm',
    'Mixed Organic Compost': 'type_mixed',
    'Premium': 'quality_premium',
    'Standard': 'quality_standard',
    'Needs screening': 'quality_screening',
  };

  static const List<TroubleshootingEntry> troubleshootingEntries = [
    TroubleshootingEntry(
      icon: Icons.warning_amber_rounded,
      issueKey: 'problem_foul_smell',
      diagnosisMr: 'जास्त आर्द्रता किंवा जास्त नत्रयुक्त साहित्य',
      actionMr: 'कोरडी पाने, भुसा, करवंटी घाला आणि थर उलटा.',
    ),
    TroubleshootingEntry(
      icon: Icons.local_fire_department_outlined,
      issueKey: 'problem_no_heat',
      diagnosisMr: 'ओलावा कमी किंवा नत्र कमी',
      actionMr: 'थोडे पाणी, शेणखत किंवा हिरवे साहित्य मिसळा.',
    ),
    TroubleshootingEntry(
      icon: Icons.pest_control_rodent_outlined,
      issueKey: 'problem_flies',
      diagnosisMr: 'स्वयंपाकघरातील कचरा उघडा राहिला आहे',
      actionMr: 'कोरड्या कार्बन थराने झाका आणि पात्र बंद ठेवा.',
    ),
    TroubleshootingEntry(
      icon: Icons.hourglass_bottom_rounded,
      issueKey: 'problem_slow',
      diagnosisMr: 'वायुवहन कमी किंवा कोरडे व ओले साहित्य असंतुलित',
      actionMr: 'थर हलवा, पाणी समतोल ठेवा आणि कार्बन-नायट्रोजन प्रमाण सुधारा.',
    ),
    TroubleshootingEntry(
      icon: Icons.water_drop_outlined,
      issueKey: 'problem_too_wet',
      diagnosisMr: 'साहित्य अतिआर्द्र झाले आहे',
      actionMr: 'सुकी पाने, करवंटी किंवा चुरगळलेला कागद घाला.',
    ),
    TroubleshootingEntry(
      icon: Icons.sunny,
      issueKey: 'problem_too_dry',
      diagnosisMr: 'ओलावा अपुरा आहे',
      actionMr: 'हलके पाणी शिंपडा आणि थर पुन्हा तपासा.',
    ),
    TroubleshootingEntry(
      icon: Icons.layers_clear_outlined,
      issueKey: 'problem_compact',
      diagnosisMr: 'ढीग घट्ट झाला असून हवेची जागा कमी आहे',
      actionMr: 'कंपोस्ट उलटा आणि भुसा किंवा काडीकचरा मिसळा.',
    ),
  ];

  static const List<String> samplePhaseLabelsMarathi = [
    'कच्चा माल संकलन',
    'वर्गीकरण',
    'मिश्रण व थर रचना',
    'प्रारंभिक भरणी',
    'उष्ण सक्रिय अवस्था',
    'उलथापालथ / वायुवहन',
    'आर्द्रता समायोजन',
    'थंडावणे',
    'परिपक्वता',
    'तयार कंपोस्ट',
  ];

  static String formatDate(DateTime date, String localeCode) {
    return DateFormat('dd MMM yyyy', localeCode).format(date);
  }

  static String formatNumber(double value) {
    final hasDecimals = value != value.roundToDouble();
    return hasDecimals ? value.toStringAsFixed(1) : value.toStringAsFixed(0);
  }

  static IconData iconForPhase(String phase) {
    switch (phase) {
      case 'Raw Material Collection':
        return Icons.agriculture_rounded;
      case 'Segregation':
        return Icons.sort_rounded;
      case 'Mixing and Layering':
        return Icons.layers_rounded;
      case 'Fresh Loading':
        return Icons.inventory_2_rounded;
      case 'Active Heating':
        return Icons.local_fire_department_rounded;
      case 'Turning / Aeration':
        return Icons.autorenew_rounded;
      case 'Moisture Adjustment':
        return Icons.water_drop_rounded;
      case 'Cooling':
        return Icons.ac_unit_rounded;
      case 'Curing / Maturing':
        return Icons.eco_rounded;
      case 'Ready Compost':
        return Icons.check_circle_rounded;
      default:
        return Icons.timelapse_rounded;
    }
  }

  static IconData iconForMaterialCategory(String category) {
    switch (category) {
      case 'Carbon source':
        return Icons.park_rounded;
      case 'Nitrogen source':
        return Icons.grass_rounded;
      case 'Activator':
        return Icons.bolt_rounded;
      case 'Moisture source':
        return Icons.water_drop_rounded;
      case 'Bulking agent':
        return Icons.inventory_2_rounded;
      case 'Mineral additive':
        return Icons.science_rounded;
      default:
        return Icons.widgets_rounded;
    }
  }
}
