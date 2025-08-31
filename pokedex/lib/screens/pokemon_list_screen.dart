
import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon.dart';
import 'package:pokedex/models/region.dart';
import 'package:pokedex/screens/pokemon_detail_screen.dart';
import 'package:pokedex/services/pokemon_scraper.dart';

class PokemonListScreen extends StatefulWidget {
  final Region region;

  const PokemonListScreen({super.key, required this.region});

  @override
  State<PokemonListScreen> createState() => _PokemonListScreenState();
}

class _PokemonListScreenState extends State<PokemonListScreen> {
  late Future<List<Pokemon>> _futurePokemons;
  List<Pokemon> _allPokemons = [];
  List<Pokemon> _filteredPokemons = [];
  String _searchText = '';
  String? _selectedType;

  @override
  void initState() {
    super.initState();
    _futurePokemons = PokemonScraper().fetchPokemonData();
    _futurePokemons.then((pokemons) {
      setState(() {
        _allPokemons = pokemons
            .where((pokemon) =>
                pokemon.id >= widget.region.startId && pokemon.id <= widget.region.endId)
            .toList();
        _filteredPokemons = _allPokemons;
      });
    });
  }

  void _filterPokemons() {
    setState(() {
      _filteredPokemons = _allPokemons.where((pokemon) {
        final nameMatches = pokemon.name.toLowerCase().contains(_searchText.toLowerCase());
        final typeMatches = _selectedType == null || pokemon.types.contains(_selectedType);
        return nameMatches && typeMatches;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.region.name),
      ),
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
              items: <String>['Fire', 'Grass', 'Water', 'Electric', 'Psychic', 'Normal', 'Fighting', 'Flying', 'Poison', 'Ground', 'Rock', 'Bug', 'Ghost', 'Steel', 'Dragon', 'Ice', 'Dark', 'Fairy']
                  .map<DropdownMenuItem<String>>((String value) {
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
              future: _futurePokemons,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting && _allPokemons.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('${snapshot.error}'),
                  );
                } else {
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _filteredPokemons.length,
                    itemBuilder: (context, index) {
                      final pokemon = _filteredPokemons[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PokemonDetailScreen(pokemon: pokemon),
                            ),
                          );
                        },
                        child: Card(
                          child: Column(
                            children: [
                              Expanded(
                                child: Image.network(
                                  pokemon.imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  pokemon.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Text(pokemon.types.join(', ')),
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
