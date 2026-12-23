import '../enums/service_category_enum.dart';

class SearchSalonsParamsEntity {
  final String query;
  final ServiceCategoryEnum? category;

  const SearchSalonsParamsEntity({
    this.query = '',
    this.category,
  });
}
