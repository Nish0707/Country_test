part of 'country_bloc.dart';

@immutable
abstract class CountryEvent extends Equatable {
  const CountryEvent();

  @override
  List<Object> get props => [];
}

class LoadCountriesEvent extends CountryEvent {}

class SearchCountriesEvent extends CountryEvent {
  final String query;
  const SearchCountriesEvent(this.query);

  @override
  List<Object> get props => [query];
}