import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../widgets/custom_image_network.dart';

import '../models/pokemon_card.dart';

class PokemonScreen extends StatefulWidget {
  final PokemonCard pokemon;
  final String id;

  const PokemonScreen({super.key, required this.pokemon, required this.id});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pokemon.name)),
      body: Animate(
        effects: const [FadeEffect()],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.pokemon.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.0),
                ),
                const SizedBox(height: 16.0),
                CustomImageNetwork(imageUrl: widget.pokemon.imageHigh),
                const SizedBox(height: 16.0),
                Text(
                  'Illustrator: ${widget.pokemon.illustrator ?? 'Unknown'}',
                  style: const TextStyle(fontSize: 16.0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
