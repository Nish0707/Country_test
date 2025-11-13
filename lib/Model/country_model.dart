
class Country {
  final String commonName;
  final String officialName;
  final String cca2;
  final String region;
  final int population;
  final double area;
  final String flagPngUrl;

  final String capital;
  final String currencyName;
  final String currencySymbol;
  final List<String> languages;

  Country({
    required this.commonName,
    required this.officialName,
    required this.cca2,
    required this.region,
    required this.population,
    required this.area,
    required this.flagPngUrl,
    required this.capital,
    required this.currencyName,
    required this.currencySymbol,
    required this.languages,
  });
  factory Country.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? currencyMap = json['currencies'];
    String currencyCode = currencyMap != null ? currencyMap.keys.first : 'N/A';
    Map<String, dynamic>? currencyDetails = currencyMap?[currencyCode];

    String capital = (json['capital'] is List && json['capital'].isNotEmpty)
        ? json['capital'][0] as String
        : 'N/A';

    List<String> languages = (json['languages'] as Map<String, dynamic>?)
        ?.values
        .map((e) => e.toString())
        .toList() ?? ['N/A'];

    return Country(
      commonName: json['name']['common'] as String,
      officialName: json['name']['official'] as String,
      cca2: json['cca2'] as String,
      region: json['region'] as String,
      population: json['population'] as int,
      area: (json['area'] as num).toDouble(),
      flagPngUrl: json['flags']['png'] as String,

      capital: capital,
      currencyName: currencyDetails?['name'] as String? ?? 'N/A',
      currencySymbol: currencyDetails?['symbol'] as String? ?? '',
      languages: languages,
    );
  }
}