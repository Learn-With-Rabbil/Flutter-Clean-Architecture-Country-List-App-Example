import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/repository/country_repository.dart';
import 'country_event.dart';
import 'country_state.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository repository;

  CountryBloc({required this.repository}) : super(const CountryInitial()) {
    on<LoadCountriesEvent>(_onLoadCountries);
    on<SearchCountriesEvent>(_onSearchCountries);
    on<ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onLoadCountries(
    LoadCountriesEvent event,
    Emitter<CountryState> emit,
  ) async {
    emit(const CountryLoading());
    try {
      final countries = await repository.getCountries();
      emit(CountryLoaded(countries));
    } catch (e) {
      emit(CountryError(e.toString()));
    }
  }

  Future<void> _onSearchCountries(
    SearchCountriesEvent event,
    Emitter<CountryState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(const LoadCountriesEvent());
      return;
    }

    emit(const CountryLoading());
    try {
      final countries = await repository.searchCountries(event.query);
      emit(CountryLoaded(countries));
    } catch (e) {
      emit(CountryError(e.toString()));
    }
  }

  Future<void> _onClearSearch(
    ClearSearchEvent event,
    Emitter<CountryState> emit,
  ) async {
    add(const LoadCountriesEvent());
  }
}
