import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Color/Colors.dart';
import '../Controller/Country_repo.dart';
import '../Model/country_model.dart';
import '../app routes/routes.dart';
import '../bloc/country/country_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CountryBloc>().add(LoadCountriesEvent());
  }

  void _searchCountries(String query) {
    context.read<CountryBloc>().add(SearchCountriesEvent(query));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: (){}, icon: Icon(Icons.settings,color: Colors.yellow,))],
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios,color: Colors.yellow,)),
        title:  Text("World Explorer",style:GoogleFonts.nabla(),),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A233A),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration:  InputDecoration(
                        hintText: 'Search country...',
                        hintStyle: GoogleFonts.poppins(),
                        border: InputBorder.none,
                      ),
                      onChanged: _searchCountries,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: BlocBuilder<CountryBloc, CountryState>(
                builder: (context, state) {
                  return _buildContent(state, context);
                },
              ),
            ),
          ],
        ),
      ),


      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.chat_outlined, color: Colors.white),
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.chatBot);
        },
      ),
    );
  }

  Widget _buildContent(CountryState state, BuildContext context) {
    if (state is CountryLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is CountryError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              state.message,
              style: const TextStyle(fontSize: 16, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<CountryBloc>().add(LoadCountriesEvent());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    } else if (state is CountryLoaded) {
      if (state.filteredCountries.isEmpty) {
        return const Center(
          child: Text(
            'No countries found',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        );
      }
      return _buildCountryGrid(state.filteredCountries, context);
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }

  Widget _buildCountryGrid(List<Country> countries, BuildContext context) {
    return GridView.builder(
      itemCount: countries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (context, index) {
        final country = countries[index];
        final gradient = CountryGradients.gradients[country.commonName] ??
            const LinearGradient(colors: [Colors.grey, Colors.white]);
        final flagEmoji = CountryRepository.getFlagEmoji(country.commonName);

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.details,
              arguments: country,
            );
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  spreadRadius: 2,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(flagEmoji, style: const TextStyle(fontSize: 40)),
                const SizedBox(height: 10),
                Text(
                  country.commonName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}