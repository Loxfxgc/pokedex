import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon.dart';
import 'package:pokedex/screens/pokemon_detail_screen.dart';
import 'package:pokedex/services/pokemon_scraper.dart';
import 'package:pokedex/utils/color_utils.dart';

class AllPokemonScreen extends StatefulWidget {
  const AllPokemonScreen({super.key});

  @override
  State<AllPokemonScreen> createState() => _AllPokemonScreenState();
}

class _AllPokemonScreenState extends State<AllPokemonScreen> {
  late Future<List<Pokemon>> futurePokemons;
  List<Pokemon> _allPokemons = [];
  List<Pokemon> _filteredPokemons = [];
  String _searchText = '';
  String? _selectedType;

  @override
  void initState() {
    super.initState();
    futurePokemons = PokemonScraper().fetchPokemonData();
    futurePokemons.then((pokemons) {
      setState(() {
        _allPokemons = pokemons;
        _filteredPokemons = pokemons;
      });
    });
  }

  void _filterPokemons() {
    setState(() {
      _filteredPokemons = _allPokemons.where((pokemon) {
        final nameMatches = pokemon.name.toLowerCase().contains(
          _searchText.toLowerCase(),
        );
        final typeMatches =
            _selectedType == null || pokemon.types.contains(_selectedType);
        return nameMatches && typeMatches;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Pokemon')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                _searchText = value;
                _filterPokemons();
              },
              decoration: const InputDecoration(
                labelText: 'Search Pokemon',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: DropdownButton<String>(
              value: _selectedType,
              hint: const Text('Filter by Type'),
              isExpanded: true,
              items:
                  <String>[
                    'Fire',
                    'Grass',
                    'Water',
                    'Electric',
                    'Psychic',
                    'Normal',
                    'Fighting',
                    'Flying',
                    'Poison',
                    'Ground',
                    'Rock',
                    'Bug',
                    'Ghost',
                    'Steel',
                    'Dragon',
                    'Ice',
                    'Dark',
                    'Fairy',
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedType = newValue;
                  _filterPokemons();
                });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Pokemon>>(
              future: futurePokemons,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    _allPokemons.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('${snapshot.error}'));
                } else {
                  return ListView.builder(
                    itemCount: _filteredPokemons.length,
                    itemBuilder: (context, index) {
                      final pokemon = _filteredPokemons[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PokemonDetailScreen(pokemon: pokemon),
                            ),
                          );
                        },
                        child: Card(
                          margin: const EdgeInsets.all(8.0),
                          color: getColorForType(pokemon.types.first),
                          child: Row(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                padding: const EdgeInsets.all(8.0),
                                child: Image.network(
                                  pokemon.imageUrl,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.image_not_supported),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12.0,
                                    horizontal: 8.0,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        pokemon.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        pokemon.types.join(', '),
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
