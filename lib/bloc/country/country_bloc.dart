import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import '../../Model/country_model.dart';
import '../../Controller/Country_repo.dart';

part 'country_event.dart';
part 'country_state.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  CountryBloc() : super(CountryInitial()) {
    on<LoadCountriesEvent>(_onLoadCountries);
    on<SearchCountriesEvent>(_onSearchCountries);
  }

  void _onLoadCountries(LoadCountriesEvent event, Emitter<CountryState> emit) async {
    emit(CountryLoading());

    try {
      final countries = CountryRepository.getAllCountries();
      emit(CountryLoaded(
        countries: countries,
        filteredCountries: countries,
      ));
    } catch (e) {
      emit(CountryError('Failed to load countries: $e'));
    }
  }

  void _onSearchCountries(SearchCountriesEvent event, Emitter<CountryState> emit) {
    if (state is CountryLoaded) {
      final currentState = state as CountryLoaded;

      if (event.query.isEmpty) {
        emit(currentState.copyWith(filteredCountries: currentState.countries));
      } else {
        final filtered = currentState.countries.where((country) {
          return country.commonName.toLowerCase().contains(event.query.toLowerCase());
        }).toList();

        emit(currentState.copyWith(filteredCountries: filtered));
      }
    }
  }
}