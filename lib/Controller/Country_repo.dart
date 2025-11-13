
import 'dart:convert';
import '../Model/country_model.dart';


class CountryRepository {
  static const String rawCountryData = '''
  [
    {"name":{"common":"Wallis and Futuna","official":"Territory of the Wallis and Futuna Islands"},"cca2":"WF","region":"Oceania","population":11620,"area":142.0,"flags":{"png":"https://flagcdn.com/w320/wf.png"},"capital":["Mata-Utu"],"currencies":{"XPF":{"name":"CFP franc","symbol":"₣"}},"languages":{"fra":"French"}},
    {"name":{"common":"Bolivia","official":"Plurinational State of Bolivia"},"cca2":"BO","region":"Americas","population":11365333,"area":1098581.0,"flags":{"png":"https://flagcdn.com/w320/bo.png"},"capital":["Sucre"],"currencies":{"BOB":{"name":"Boliviano","symbol":"Bs."}},"languages":{"aym":"Aymara","grn":"Guaraní","que":"Quechua","spa":"Spanish"}},
    {"name":{"common":"Marshall Islands","official":"Republic of the Marshall Islands"},"cca2":"MH","region":"Oceania","population":42418,"area":181.0,"flags":{"png":"https://flagcdn.com/w320/mh.png"},"capital":["Majuro"],"currencies":{"USD":{"name":"United States dollar","symbol":""}},"languages":{"eng":"English","mah":"Marshallese"}},
    {"name":{"common":"British Indian Ocean Territory","official":"British Indian Ocean Territory"},"cca2":"IO","region":"Africa","population":0,"area":60.0,"flags":{"png":"https://flagcdn.com/w320/io.png"},"capital":["Camp Thunder Cove"],"currencies":{"USD":{"name":"United States dollar","symbol":""}},"languages":{"eng":"English"}},
    {"name":{"common":"India","official":"Republic of India"},"cca2":"IN","region":"Asia","population":1417492000,"area":3287263.0,"flags":{"png":"https://flagcdn.com/w320/in.png"},"capital":["New Delhi"],"currencies":{"INR":{"name":"Indian rupee","symbol":"₹"}},"languages":{"eng":"English","hin":"Hindi"}}
  ]
  ''';

  static final Map<String, String> flagEmojis = {
    "India": "🇮🇳",
    "Wallis and Futuna": "🇼🇫",
    "Bolivia": "🇧🇴",
    "Marshall Islands": "🇲🇭",
    "British Indian Ocean Territory": "🇮🇴",
  };

  static List<Country> getAllCountries() {
    final List<dynamic> jsonList = jsonDecode(rawCountryData);
    return jsonList.map((json) => Country.fromJson(json)).toList();
  }

  static String getFlagEmoji(String countryName) {
    return flagEmojis[countryName] ?? "🏳️";
  }
}