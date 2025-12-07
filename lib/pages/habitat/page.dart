import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/habitat/list_habitat/cubit.dart';

import 'package:pokemon_sprout/data/model/habitat/pokemon_habitat_item.dart';

import 'package:pokemon_sprout/helpers/utils.dart';
import 'package:pokemon_sprout/my_app.dart';
import 'package:pokemon_sprout/pages/widget.dart';
import 'package:pokemon_sprout/routes/main_routes.dart';

class HabitatPage extends StatelessWidget {
  const HabitatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ListHabitatCubit>(create: (BuildContext context) => ListHabitatCubit(), child: const Layout());
  }
}

class Layout extends StatefulWidget {
  const Layout({super.key});
  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  List<PokemonHabitatItem> listHabitat = [];

  @override
  void initState() {
    context.read<ListHabitatCubit>().fetchHabitat();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ListHabitatCubit, ListHabitatState>(
          listener: (context, state) {
            handleResp(state);
          },
        ),
      ],
      child: PokemonScreenWrapper(
        title: "Pokémon Habitat",
        showAppBar: false,
        body: listHabitat.isEmpty && context.watch<ListHabitatCubit>().state.isProcessing()
            ? const Center(child: CircularProgressIndicator())
            : _buildHabitatGrid(context, listHabitat),
      ),
    );
  }

  Widget _buildHabitatGrid(BuildContext context, List<PokemonHabitatItem> habitats) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / 150).floor();

        return GridView.builder(
          primary: true,
          shrinkWrap: true,
          itemCount: habitats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount < 2 ? 2 : crossAxisCount,
            childAspectRatio: 2.5,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final item = habitats[index];
            return HabitatGridItem(
              name: item.name,

              color: UtilFunc.getHabitatColor(item.name),
              onTap: () {
                RoutePokemonByHabitat.navigate(context: context, habitatName: item.name);
              },
            );
          },
        );
      },
    );
  }

  void handleResp(ListHabitatState state) {
    if (state.isProcessing() && listHabitat.isEmpty) {
      App.showLoadingHUD();
    } else {
      App.hideLoadingHUD();
      if (state.isSuccess()) {
        final newHabitats = state.getData().results!;

        setState(() {
          listHabitat.addAll(newHabitats);
        });
      } else if (state.isFailed()) {
        final failedState = state as Failed;
        App.showFlashToastError(context: context, message: failedState.getErrorMessage());
      }
    }
  }
}
