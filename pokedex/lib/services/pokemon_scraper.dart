
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html;
import 'package:pokedex/models/pokemon.dart';

class PokemonScraper {
  Future<List<Pokemon>> fetchPokemonData() async {
    final response = await http.get(Uri.parse('https://pokemondb.net/pokedex/all'));
    if (response.statusCode == 200) {
      final document = html.parse(response.body);
      final rows = document.querySelectorAll('table#pokedex > tbody > tr');
      final List<Pokemon> pokemonList = [];

      for (final row in rows) {
        final columns = row.querySelectorAll('td');
        if (columns.isNotEmpty) {
          final id = int.tryParse(columns[0].querySelector('.infocard-cell-data')?.text.trim() ?? '0') ?? 0;
          final name = columns[1].querySelector('a')?.text.trim() ?? '';
          final imageUrl = columns[0].querySelector('img')?.attributes['src'] ?? '';
          final types = columns[2].querySelectorAll('a').map((type) => type.text.trim()).toList();
          final total = int.tryParse(columns[3].text.trim() ?? '0') ?? 0;
          final hp = int.tryParse(columns[4].text.trim() ?? '0') ?? 0;
          final attack = int.tryParse(columns[5].text.trim() ?? '0') ?? 0;
          final defense = int.tryParse(columns[6].text.trim() ?? '0') ?? 0;
          final spAtk = int.tryParse(columns[7].text.trim() ?? '0') ?? 0;
          final spDef = int.tryParse(columns[8].text.trim() ?? '0') ?? 0;
          final speed = int.tryParse(columns[9].text.trim() ?? '0') ?? 0;

          if (name.isNotEmpty && imageUrl.isNotEmpty && types.isNotEmpty) {
            pokemonList.add(Pokemon(
              id: id,
              name: name,
              imageUrl: imageUrl,
              types: types,
              total: total,
              hp: hp,
              attack: attack,
              defense: defense,
              spAtk: spAtk,
              spDef: spDef,
              speed: speed,
            ));
          }
        }
      }
      return pokemonList;
    } else {
      throw Exception('Failed to load Pokemon data');
    }
  }
}
