import 'package:flutter/widgets.dart';

import '../../../domain/dto/enums/service_category_enum.dart';

class ExploreStore extends ChangeNotifier {
  final searchController = TextEditingController();

  ServiceCategoryEnum? _selectedCategory;

  ServiceCategoryEnum? get selectedCategory => _selectedCategory;

  set selectedCategory(ServiceCategoryEnum? newCategory) {
    _selectedCategory = newCategory;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
