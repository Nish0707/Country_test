part of 'country_bloc.dart';

@immutable
abstract class CountryState extends Equatable {
  const CountryState();

  @override
  List<Object> get props => [];
}

class CountryInitial extends CountryState {}

class CountryLoading extends CountryState {}

class CountryLoaded extends CountryState {
  final List<Country> countries;
  final List<Country> filteredCountries;

  const CountryLoaded({required this.countries, required this.filteredCountries});

  @override
  List<Object> get props => [countries, filteredCountries];

  CountryLoaded copyWith({
    List<Country>? countries,
    List<Country>? filteredCountries,
  }) {
    return CountryLoaded(
      countries: countries ?? this.countries,
      filteredCountries: filteredCountries ?? this.filteredCountries,
    );
  }
}

class CountryError extends CountryState {
  final String message;
  const CountryError(this.message);

  @override
  List<Object> get props => [message];
}