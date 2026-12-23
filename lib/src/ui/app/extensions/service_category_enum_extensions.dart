import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/enums/service_category_enum.dart';

extension ServiceCategoryEnumExtension on ServiceCategoryEnum {
  IconData get icon => switch (this) {
    ServiceCategoryEnum.hair => Icons.content_cut_rounded,
    ServiceCategoryEnum.barber => Icons.face_6_rounded,
    ServiceCategoryEnum.nails => Icons.back_hand_rounded,
    ServiceCategoryEnum.makeup => Icons.brush_rounded,
    ServiceCategoryEnum.eyebrows => Icons.visibility_rounded,
    ServiceCategoryEnum.skinCare => Icons.spa_rounded,
    ServiceCategoryEnum.massage => Icons.self_improvement_rounded,
  };

  String labelFrom(AppLocalizations l10n) => switch (this) {
    ServiceCategoryEnum.hair => l10n.hair,
    ServiceCategoryEnum.barber => l10n.barber,
    ServiceCategoryEnum.nails => l10n.nails,
    ServiceCategoryEnum.makeup => l10n.makeup,
    ServiceCategoryEnum.eyebrows => l10n.eyebrows,
    ServiceCategoryEnum.skinCare => l10n.skin_care,
    ServiceCategoryEnum.massage => l10n.massage,
  };
}
