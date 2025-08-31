
import 'package:flutter/material.dart';

Color getColorForType(String type) {
  switch (type.toLowerCase()) {
    case 'fire':
      return Colors.red;
    case 'water':
      return Colors.blue;
    case 'grass':
      return Colors.green;
    case 'electric':
      return Colors.yellow;
    case 'psychic':
      return Colors.purple;
    case 'normal':
      return Colors.grey;
    case 'fighting':
      return Colors.orange;
    case 'flying':
      return Colors.indigo;
    case 'poison':
      return Colors.purpleAccent;
    case 'ground':
      return Colors.brown;
    case 'rock':
      return Colors.brown[700]!;
    case 'bug':
      return Colors.lightGreen;
    case 'ghost':
      return Colors.deepPurple;
    case 'steel':
      return Colors.blueGrey;
    case 'dragon':
      return Colors.deepPurpleAccent;
    case 'ice':
      return Colors.cyan;
    case 'dark':
      return Colors.black;
    case 'fairy':
      return Colors.pinkAccent;
    default:
      return Colors.grey;
  }
}
