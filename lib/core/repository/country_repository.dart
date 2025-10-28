import '../api/api_service.dart';
import '../models/country_model.dart';

class CountryRepository {
  final ApiService apiService;

  CountryRepository({required this.apiService});

  Future<List<CountryModel>> getCountries() async {
    return await apiService.getCountries();
  }

  Future<List<CountryModel>> searchCountries(String query) async {
    return await apiService.searchCountries(query);
  }
}
