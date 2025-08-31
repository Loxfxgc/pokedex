import 'package:flutter/material.dart';
import 'package:pokedex/models/region.dart';
import 'package:pokedex/screens/pokemon_list_screen.dart';

class RegionListScreen extends StatefulWidget {
  const RegionListScreen({super.key});

  @override
  State<RegionListScreen> createState() => _RegionListScreenState();
}

class _RegionListScreenState extends State<RegionListScreen> {
  final List<Region> _allRegions = [
    Region(name: 'Kanto', startId: 1, endId: 151, starterPokemon: 'Bulbasaur (#001) – Mew (#151)'),
    Region(name: 'Johto', startId: 152, endId: 251, starterPokemon: 'Chikorita (#152) – Celebi (#251)'),
    Region(name: 'Hoenn', startId: 252, endId: 386, starterPokemon: 'Treecko (#252) – Deoxys (#386)'),
    Region(name: 'Sinnoh', startId: 387, endId: 493, starterPokemon: 'Turtwig (#387) – Arceus (#493)'),
    Region(name: 'Unova', startId: 494, endId: 649, starterPokemon: 'Victini (#494) – Genesect (#649)'),
    Region(name: 'Kalos', startId: 650, endId: 721, starterPokemon: 'Chespin (#650) – Volcanion (#721)'),
    Region(name: 'Alola', startId: 722, endId: 809, starterPokemon: 'Rowlet (#722) – Melmetal (#809)'),
    Region(name: 'Galar', startId: 810, endId: 905, starterPokemon: 'Grookey (#810) – Enamorus (#905)'),
    Region(name: 'Paldea', startId: 906, endId: 1025, starterPokemon: 'Sprigatito (#906) – Terapagos (#1025)'),
  ];

  List<Region> _filteredRegions = [];
  String _searchText = '';

  @override
  void initState() {
    super.initState();
    _filteredRegions = _allRegions;
  }

  void _filterRegions() {
    setState(() {
      _filteredRegions = _allRegions
          .where((region) => region.name.toLowerCase().contains(_searchText.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Regions'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                _searchText = value;
                _filterRegions();
              },
              decoration: const InputDecoration(
                labelText: 'Search Region',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredRegions.length,
              itemBuilder: (context, index) {
                final region = _filteredRegions[index];
                return ListTile(
                  title: Text(region.name),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PokemonListScreen(region: region),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
