import 'package:equatable/equatable.dart';
import '../../../core/models/country_model.dart';

abstract class CountryState extends Equatable {
  const CountryState();

  @override
  List<Object?> get props => [];
}

class CountryInitial extends CountryState {
  const CountryInitial();
}

class CountryLoading extends CountryState {
  const CountryLoading();
}

class CountryLoaded extends CountryState {
  final List<CountryModel> countries;

  const CountryLoaded(this.countries);

  @override
  List<Object?> get props => [countries];
}

class CountryError extends CountryState {
  final String message;

  const CountryError(this.message);

  @override
  List<Object?> get props => [message];
}
