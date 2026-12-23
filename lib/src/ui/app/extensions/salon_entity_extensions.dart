import 'package:flutter/material.dart';

import '../../../domain/dto/entities/salon_entity.dart';
import '../../../domain/dto/enums/service_category_enum.dart';
import 'service_category_enum_extensions.dart';

const _salonCoverPalettes = [
  [Color(0xFFF04C78), Color(0xFF9B3FD1)],
  [Color(0xFF1F2937), Color(0xFFB7791F)],
  [Color(0xFFFF8A80), Color(0xFFE040FB)],
  [Color(0xFF2E7D6B), Color(0xFF9CCC65)],
  [Color(0xFF8D4AE8), Color(0xFFFF7EB3)],
  [Color(0xFF5C6BC0), Color(0xFF26C6DA)],
  [Color(0xFF3E2723), Color(0xFFD84315)],
  [Color(0xFFD81B60), Color(0xFFFFB74D)],
];

extension SalonEntityExtension on SalonEntity {
  List<Color> get coverColors {
    return _salonCoverPalettes[id % _salonCoverPalettes.length];
  }

  IconData get coverIcon {
    final mainCategory = categories.firstOrNull ?? ServiceCategoryEnum.hair;

    return mainCategory.icon;
  }
}
