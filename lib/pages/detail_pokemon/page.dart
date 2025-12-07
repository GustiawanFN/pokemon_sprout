import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/pokemon/detail_pokemon/cubit.dart';
import 'package:pokemon_sprout/data/bloc/pokemon/species_detail/cubit.dart';

import 'package:pokemon_sprout/data/model/pokemon_detail/pokemon_detail.dart';
import 'package:pokemon_sprout/data/model/pokemon_species_detail/pokemon_species_detail.dart';
import 'package:pokemon_sprout/helpers/styles.dart';
import 'package:pokemon_sprout/helpers/utils.dart';

import 'package:pokemon_sprout/pages/widget.dart';
import 'package:pokemon_sprout/widgets/app_bars.dart';
import 'package:pokemon_sprout/widgets/empty_state.dart';
import 'package:pokemon_sprout/widgets/images.dart';

class PokemonDetailPage extends StatelessWidget {
  final String name;

  const PokemonDetailPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PokemonDetailCubit>(create: (BuildContext context) => PokemonDetailCubit()),
        BlocProvider<SpeciesDetailCubit>(create: (BuildContext context) => SpeciesDetailCubit()),
      ],
      child: Layout(name: name),
    );
  }
}

class Layout extends StatefulWidget {
  final String name;
  const Layout({super.key, required this.name});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> with SingleTickerProviderStateMixin {
  double _sheetOffset = 0.0;
  late AnimationController _pokeballController;

  PokemonDetail? _detail;
  PokemonSpeciesDetail? _species;
  Color _primaryColor = Colors.grey.shade600;
  bool _isLoading = true;
  bool _isFailed = false;
  String _error = '';

  final DraggableScrollableController sheetController = DraggableScrollableController();
  double sheetValue = 0.25;

  @override
  void initState() {
    super.initState();
    _pokeballController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();

    sheetController.addListener(() {
      setState(() => sheetValue = sheetController.size);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PokemonDetailCubit>().getPokemonDetail(widget.name.toLowerCase());
      context.read<SpeciesDetailCubit>().getSpeciesDetail(widget.name.toLowerCase());
    });
  }

  @override
  void dispose() {
    _pokeballController.dispose();
    super.dispose();
  }

  void _reloadDetails() {
    context.read<PokemonDetailCubit>().getPokemonDetail(widget.name.toLowerCase());
    context.read<SpeciesDetailCubit>().getSpeciesDetail(widget.name.toLowerCase());
    setState(() {
      _isLoading = true;
      _isFailed = false;
      _error = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool overallLoading = _isLoading || (_detail == null || _species == null);
    final bool overallFailed = _isFailed;

    double bounce = Curves.elasticOut.transform(1 - _sheetOffset);

    return MultiBlocListener(
      listeners: [
        BlocListener<PokemonDetailCubit, PokemonDetailState>(listener: (context, state) => handleDetailPokemon(state)),
        BlocListener<SpeciesDetailCubit, SpeciesDetailState>(listener: (context, state) => handleDetailSpecies(state)),
      ],
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: _primaryColor,
        appBar: appbarStandard(title: "", colorBG: _primaryColor.withOpacity(1 - _sheetOffset), colorFG: Colors.white),
        body: Stack(
          children: [
            RotatingPokeball(color: StyleColors.softGrey, sheetOffset: _sheetOffset, controller: _pokeballController),

            Positioned(
              left: 20,
              top: 200,
              child: Opacity(
                opacity: 0.3 * (1 - _sheetOffset),
                child: ImageAsset(filename: 'dotted.png', width: 150, height: 150, color: StyleColors.softGrey),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + kToolbarHeight,
              left: 20,
              right: 20,
              child: PokemonHeader(name: widget.name, detail: _detail, primaryColor: _primaryColor),
            ),

            NotificationListener<DraggableScrollableNotification>(
              onNotification: (notification) {
                setState(() {
                  _sheetOffset = (notification.extent - 0.60) / (0.90 - 0.60);
                  _sheetOffset = _sheetOffset.clamp(0.0, 1.0);
                });
                return true;
              },
              child: DraggableScrollableActuator(
                child: DraggableScrollableSheet(
                  controller: sheetController,
                  initialChildSize: 0.60,
                  minChildSize: 0.60,
                  maxChildSize: 0.90,
                  snap: true,
                  builder: (context, scrollController) {
                    return NotificationListener<UserScrollNotification>(
                      onNotification: (n) {
                        if (scrollController.position.pixels <= 0 && n.direction == ScrollDirection.forward && sheetController.size > 0.60) {
                          sheetController.animateTo(0.60, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                        }
                        return false;
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                        ),
                        child: overallFailed
                            ? PokemonErrorState(errorMessage: _error, onReload: _reloadDetails, primaryColor: _primaryColor)
                            : PokemonDetailBody(
                                detail: _detail,
                                species: _species,
                                isLoading: overallLoading,
                                isFailed: overallFailed,
                                error: _error,
                                scrollController: scrollController,
                                primaryColor: _primaryColor,
                              ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Positioned(
              top: lerpDouble(MediaQuery.of(context).size.height * 0.22, MediaQuery.of(context).size.height * 0.10, _sheetOffset),
              left: 0,
              right: 0,
              child: Transform.scale(
                scale: 0.25 + (0.85 * bounce),
                child: Opacity(
                  opacity: Curves.easeOutQuart.transform(1 - _sheetOffset),
                  child: PokemonImage(detail: _detail, isLoading: overallLoading, isFailed: overallFailed, error: _error, height: 200),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void handleDetailPokemon(PokemonDetailState state) {
    if (state.isLoading()) {
      setState(() {
        _isLoading = true;
      });
    } else if (state.isFailed()) {
      final failedState = state as PokemonDetailFailed;

      setState(() {
        _isLoading = false;
        _isFailed = true;
        _error = failedState.error;
      });
    } else if (state.isSuccess()) {
      final detail = state.detail;
      final type1 = detail.types.isNotEmpty ? detail.types.first : 'normal';
      setState(() {
        _detail = detail;
        _primaryColor = UtilFunc.getPrimaryColorByType(type1);

        if (_species != null || _isFailed) {
          _isLoading = false;
        }
      });
    }
  }

  void handleDetailSpecies(SpeciesDetailState state) {
    if (state.isFailed()) {
      final failedState = state as SpeciesDetailFailed;

      setState(() {
        _isLoading = false;
        _isFailed = true;
        _error = failedState.error;
      });
    } else if (state.isSuccess()) {
      setState(() {
        _species = state.detail;

        if (_detail != null || _isFailed) {
          _isLoading = false;
        }
      });
    }
  }
}
