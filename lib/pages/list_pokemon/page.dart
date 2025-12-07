import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/pokemon/get_pokemon_by_habitat/cubit.dart';
import 'package:pokemon_sprout/data/model/pokemon_species/pokemon_species.dart';

import 'package:pokemon_sprout/my_app.dart';
import 'package:pokemon_sprout/pages/widget.dart';
import 'package:pokemon_sprout/routes/main_routes.dart';

import 'package:pokemon_sprout/widgets/empty_state.dart';

class PokemonListByHabitatPage extends StatelessWidget {
  final String habitatName;
  const PokemonListByHabitatPage({super.key, required this.habitatName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ListPokemonCubit>(
      create: (BuildContext context) => ListPokemonCubit(),
      child: Layout(habitatName: habitatName),
    );
  }
}

class Layout extends StatefulWidget {
  final String habitatName;
  const Layout({super.key, required this.habitatName});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  List<PokemonSpecies> pokemonList = [];

  @override
  void initState() {
    getPokemon();
    super.initState();
  }

  getPokemon() {
    context.read<ListPokemonCubit>().fetchPokemons(widget.habitatName);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [BlocListener<ListPokemonCubit, ListPokemonState>(listener: (_, state) => handleResp(state))],
      child: PokemonScreenWrapper(
        title: "Pokédex",
        showAppBar: true,
        body: context.watch<ListPokemonCubit>().state.isProcessing()
            ? const PokemonGridSkeleton()
            : pokemonList.isEmpty
            ? PokemonEmptyState(onReload: () => getPokemon())
            : _buildPokemonGrid(pokemonList),
      ),
    );
  }

  Widget _buildPokemonGrid(List<PokemonSpecies> pokemons) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desiredItemWidth = 150;
        final desiredItemHeight = 110;

        final crossAxisCount = (constraints.maxWidth / desiredItemWidth).floor().clamp(2, 6);
        final aspectRatio = desiredItemWidth / desiredItemHeight;

        return GridView.builder(
          padding: EdgeInsets.only(top: 40, bottom: 50),
          itemCount: pokemons.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: aspectRatio,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final item = pokemons[index];
            return PokemonGridItem(
              name: item.name,
              imageUrl: item.imageUrl,
              habitat: widget.habitatName,
              onTap: () {
                RoutePokemonDetail.navigate(context: context, name: item.name);
              },
            );
          },
        );
      },
    );
  }

  void handleResp(ListPokemonState state) {
    if (state.isProcessing() && pokemonList.isEmpty) {
      App.showLoadingHUD();
    } else {
      App.hideLoadingHUD();
      if (state.isSuccess()) {
        setState(() {
          pokemonList.addAll(state.getListSpecies());
        });
      } else if (state.isFailed()) {
        App.showFlashToastError(context: context, message: state.getErrorMessage());
      }
    }
  }
}
