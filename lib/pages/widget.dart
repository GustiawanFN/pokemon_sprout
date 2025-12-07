import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/pokemon/evolution/cubit.dart' show EvolutionCubit, EvolutionState;
import 'package:pokemon_sprout/data/model/evolution/evolution_chain_link.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_detail.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_item_data.dart';
import 'package:pokemon_sprout/data/model/pokemon_detail/pokemon_detail.dart';
import 'package:pokemon_sprout/data/model/pokemon_species_detail/pokemon_species_detail.dart';
import 'package:pokemon_sprout/helpers/extensions.dart';
import 'package:pokemon_sprout/helpers/styles.dart';
import 'package:pokemon_sprout/helpers/utils.dart';
import 'package:pokemon_sprout/widgets/app_bars.dart';
import 'package:pokemon_sprout/widgets/empty_state.dart';
import 'package:pokemon_sprout/widgets/images.dart';
import 'package:pokemon_sprout/widgets/skeleton.dart';
import 'package:audioplayers/audioplayers.dart';

class PokemonScreenWrapper extends StatelessWidget {
  final String title;
  final Widget body;
  final bool showAppBar;

  const PokemonScreenWrapper({super.key, required this.title, required this.body, this.showAppBar = false});

  @override
  Widget build(BuildContext context) {
    final double topPadding = showAppBar ? MediaQuery.of(context).padding.top + kToolbarHeight + 8 : 50;

    return Scaffold(
      backgroundColor: Colors.white,

      extendBodyBehindAppBar: true,

      appBar: showAppBar ? appbarStandard(title: "", colorBG: Colors.transparent) : null,

      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -90,

            child: ImageAsset(filename: 'pokeball.png', color: Colors.grey.shade300, width: 300, height: 300),
          ),

          Padding(
            padding: EdgeInsets.only(top: topPadding, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),

                const SizedBox(height: 16),

                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HabitatGridItem extends StatelessWidget {
  final String name;
  final Color color;
  final VoidCallback onTap;

  const HabitatGridItem({super.key, required this.name, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16.0),
          // boxShadow: [BoxShadow(color: color.withOpacity(0.4), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3))],
        ),

        child: Stack(
          children: [
            Positioned(
              right: -20,
              child: Opacity(
                opacity: 0.3,
                child: ImageAsset(filename: 'pokeball.png', color: StyleColors.softGrey, width: 90, height: 90),
              ),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  name.toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PokemonGridItem extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String habitat;
  final VoidCallback? onTap;

  const PokemonGridItem({super.key, required this.name, required this.imageUrl, required this.habitat, this.onTap});

  @override
  Widget build(BuildContext context) {
    final bg = UtilFunc.getHabitatColor(habitat);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              right: -35,
              bottom: -40,
              child: Opacity(
                opacity: 0.22,
                child: ImageAsset(filename: "pokeball.png", width: 120, color: StyleColors.softGrey),
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.capitalizeFirst(),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(.28), borderRadius: BorderRadius.circular(30)),
                  child: Text(
                    habitat.capitalizeFirst(),
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                ),
              ],
            ),

            Positioned(right: -10, bottom: -10, child: Image.network(imageUrl, width: 90, height: 90, fit: BoxFit.contain)),
          ],
        ),
      ),
    );
  }
}

class PokemonGridSkeleton extends StatelessWidget {
  final int itemCount;
  const PokemonGridSkeleton({super.key, this.itemCount = 12});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desiredItemWidth = 150;
        final desiredItemHeight = 110;
        final crossAxisCount = (constraints.maxWidth / desiredItemWidth).floor().clamp(2, 6);
        final aspectRatio = desiredItemWidth / desiredItemHeight;

        return GridView.builder(
          itemCount: itemCount,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: aspectRatio,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey.shade300.withOpacity(.5), borderRadius: BorderRadius.circular(16)),
              child: const Skeleton(height: 20, width: 80),
            ),
          ),
        );
      },
    );
  }
}

class TypeChip extends StatelessWidget {
  final String type;

  const TypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: Colors.white.withOpacity(.3), borderRadius: BorderRadius.circular(15)),
      child: Text(
        type.toUpperCase(),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class PokemonHeader extends StatelessWidget {
  final String name;
  final PokemonDetail? detail;
  final Color primaryColor;

  const PokemonHeader({super.key, required this.name, required this.detail, required this.primaryColor});

  String get pokemonId {
    if (detail != null) {
      return "#${detail!.id.toString().padLeft(3, '0')}";
    }
    return "";
  }

  @override
  Widget build(BuildContext context) {
    final pokemonName = detail?.name ?? name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              pokemonName.toTitleCase(),
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              pokemonId,
              style: TextStyle(fontSize: 22, color: Colors.white.withOpacity(.8), fontWeight: FontWeight.bold),
            ),
          ],
        ),

        const SizedBox(height: 4),

        if (detail != null && detail!.types.isNotEmpty)
          Row(
            children: detail!.types
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: TypeChip(type: e),
                  ),
                )
                .toList(),
          ),

        const SizedBox(height: 8),
      ],
    );
  }
}

class AboutSection extends StatelessWidget {
  final PokemonDetail detail;
  final PokemonSpeciesDetail species;
  final ScrollController scrollController;

  const AboutSection({super.key, required this.detail, required this.species, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final double maleRate = species.maleRatePercent;
    final double femaleRate = species.femaleRatePercent;

    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Description"),
          const SizedBox(height: 8),

          Text(species.description, style: TextStyle(color: Colors.grey.shade800, fontSize: 16)),

          const SizedBox(height: 20),

          _sectionTitle("Profile"),
          const SizedBox(height: 10),
          // _infoCard("Height", "${detail.height / 10} m", "Weight", "${detail.weight / 10} kg"),
          _infoCard("Height", "${detail.height / 10} m", "Weight", "${detail.weight / 10} kg", detail.abilities),

          const SizedBox(height: 20),

          _sectionTitle("Breeding"),
          const SizedBox(height: 10),

          _infoRow(
            "Gender",
            maleRate == 0.0 && femaleRate == 0.0 ? 'Genderless' : '♂ ${maleRate.toStringAsFixed(0)}%   ♀ ${femaleRate.toStringAsFixed(0)}%',
          ),

          _infoRow("Egg Groups", species.eggGroups.join(', ')),

          _infoRow("Habitat", species.habitat),

          _infoRow("Color", species.color),

          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(
    text,
    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
  );

  Row _infoRow(String key, String val) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(key, style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
      Text(val, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
    ],
  );

  Widget _infoCard(String a, String av, String b, String bv, List<String> abilities) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(14)),

    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _infoCardItem(a, av),
            const SizedBox(height: 40, child: VerticalDivider(color: Colors.grey)),
            _infoCardItem(b, bv),
          ],
        ),

        const Divider(height: 32, thickness: 1, color: Colors.grey),

        Row(mainAxisAlignment: MainAxisAlignment.center, children: [_infoCardItem("Abilities", abilities.map((e) => e.toTitleCase()).join(', '))]),
      ],
    ),
  );

  Widget _infoCardItem(String key, String val) => Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(key, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
      const SizedBox(height: 4),
      Text(val, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
    ],
  );
}

class BaseStatsSection extends StatefulWidget {
  final PokemonDetail detail;
  final Color primaryColor;
  final ScrollController scrollController;

  const BaseStatsSection({super.key, required this.detail, required this.primaryColor, required this.scrollController});

  @override
  State<BaseStatsSection> createState() => _BaseStatsSectionState();
}

class _BaseStatsSectionState extends State<BaseStatsSection> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final double maxStatValue = 255.0;

  final List<List<Color>> pokemonGradientColors = [
    [Color(0xFFF44336), Color(0xFFFFC107)],
    [Color(0xFF42A5F5), Color(0xFF26C6DA)],
    [Color(0xFF66BB6A), Color(0xFFA5D6A7)],
    [Color(0xFFAB47BC), Color(0xFFCE93D8)],
    [Color(0xFFFF7043), Color(0xFFFFA726)],
    [Color(0xFFEC407A), Color(0xFFEF9A9A)],
    [Color(0xFF5C6BC0), Color(0xFF90CAF9)],
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = widget.detail.stats;
    final totalStats = stats.values.fold(0, (sum, stat) => sum + stat);

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...stats.entries.map((entry) {
              int index = stats.keys.toList().indexOf(entry.key);
              final colors = pokemonGradientColors[index % pokemonGradientColors.length];

              return _buildAnimatedBar(entry.key, entry.value, colors);
            }),

            const SizedBox(height: 18),
            Divider(color: Colors.grey.shade300, thickness: 1),
            const SizedBox(height: 12),

            _buildTotalStat(totalStats),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBar(String name, int value, List<Color> colors) {
    final double progress = (value / maxStatValue) * _animation.value;

    String display = name.toUpperCase().replaceAll('-', ' ');
    if (display == 'SPECIAL ATTACK') display = 'Sp. ATK';
    if (display == 'SPECIAL DEFENSE') display = 'Sp. DEF';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9.5),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              display,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: colors.last),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text("$value", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation(_lerpGradient(colors[0], colors[1], _animation.value)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalStat(int total) {
    return Row(
      children: [
        const SizedBox(
          width: 70,
          child: Text("TOTAL", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        ),
        SizedBox(
          width: 40,
          child: Text("$total", style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: LinearProgressIndicator(
            value: (total / 600) * _animation.value,
            backgroundColor: Colors.grey.shade200,
            color: Colors.black87,
            minHeight: 7,
          ),
        ),
      ],
    );
  }

  Color _lerpGradient(Color a, Color b, double t) => Color.lerp(a, b, t) ?? a;
}

class PokemonDetailBody extends StatefulWidget {
  final PokemonDetail? detail;
  final PokemonSpeciesDetail? species;
  final bool isLoading;
  final bool isFailed;
  final String error;
  final ScrollController scrollController;
  final Color primaryColor;

  const PokemonDetailBody({
    super.key,
    required this.detail,
    required this.species,
    required this.isLoading,
    required this.isFailed,
    required this.error,
    required this.scrollController,
    required this.primaryColor,
  });

  @override
  State<PokemonDetailBody> createState() => _PokemonDetailBodyState();
}

class _PokemonDetailBodyState extends State<PokemonDetailBody> with TickerProviderStateMixin {
  EvolutionCubit? _evolutionCubit;
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _evolutionCubit?.close();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("PrimaryColor = ${widget.primaryColor}");
    if (widget.isLoading) {
      return Center(child: CircularProgressIndicator(color: widget.primaryColor));
    }
    if (widget.isFailed) {
      return Center(child: Text("Error: ${widget.error}"));
    }

    if (widget.detail == null || widget.species == null) {
      return const Center(child: Text("Data tidak lengkap."));
    }

    if (!mounted || widget.species == null) {
      return const SizedBox.shrink();
    }

    _evolutionCubit ??= EvolutionCubit()..getEvolution(widget.species!.evolutionChainId);

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Center(
            child: Container(
              width: 48,
              height: 5,
              margin: const EdgeInsets.only(bottom: 14, top: 8),
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(50)),
            ),
          ),

          TabBar(
            controller: _tabController,
            indicator: UnderlineTabIndicator(borderSide: BorderSide(color: widget.primaryColor, width: 3)),
            labelColor: widget.primaryColor,
            unselectedLabelColor: Colors.grey.shade600,
            tabs: const [
              Tab(text: "About"),
              Tab(text: "Base Stats"),
              Tab(text: "Evolution"),
              Tab(text: "Moves"),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                AboutSection(detail: widget.detail!, species: widget.species!, scrollController: widget.scrollController),
                BaseStatsSection(detail: widget.detail!, primaryColor: widget.primaryColor, scrollController: widget.scrollController),

                _evolutionCubit != null
                    ? BlocProvider.value(
                        value: _evolutionCubit!,
                        child: EvolutionSection(color: widget.primaryColor, scrollController: widget.scrollController),
                      )
                    : Center(
                        child: Text("Evolution data unavailable", style: TextStyle(color: Colors.grey.shade600)),
                      ),

                MovesSection(detail: widget.detail!, primaryColor: widget.primaryColor, scrollController: widget.scrollController),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RotatingPokeball extends StatelessWidget {
  final Color color;
  final double sheetOffset;
  final AnimationController controller;

  const RotatingPokeball({super.key, required this.color, required this.sheetOffset, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: -50,
      top: -50,
      child: RotationTransition(
        turns: controller,
        child: Opacity(
          opacity: 0.3 * (1 - sheetOffset),
          child: ImageAsset(filename: 'pokeball.png', color: color, width: 300, height: 300),
        ),
      ),
    );
  }
}

class PokemonImage extends StatefulWidget {
  final PokemonDetail? detail;
  final bool isLoading;
  final bool isFailed;
  final String error;
  final double height;

  const PokemonImage({super.key, required this.detail, this.isLoading = false, this.isFailed = false, this.error = '', this.height = 180});

  @override
  State<PokemonImage> createState() => _PokemonImageState();
}

class _PokemonImageState extends State<PokemonImage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  late Animation<double> _rotationAnimation;
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeOutBack)).animate(_controller);

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeInQuart)).animate(_controller);

    _rotationAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 0.0), weight: 80.0),

      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: -0.01), weight: 5.0),
      TweenSequenceItem(tween: Tween<double>(begin: -0.01, end: 0.01), weight: 5.0),
      TweenSequenceItem(tween: Tween<double>(begin: 0.01, end: 0.0), weight: 10.0),
    ]).animate(_controller);

    _audioPlayer = AudioPlayer();

    _startAnimationAfterImageLoad();
  }

  void _playPokemonCry() async {
    if (widget.detail == null || widget.detail!.id == 0) return;

    final cryUrl = widget.detail?.latestCryUrl ?? "";

    await _audioPlayer.stop();
    await _audioPlayer.play(UrlSource(cryUrl), volume: 0.8);
  }

  void _startAnimationAfterImageLoad() {
    if (widget.detail == null || widget.detail!.image.isEmpty) return;

    final imageProvider = NetworkImage(widget.detail!.image);
    final imageStream = imageProvider.resolve(const ImageConfiguration());

    imageStream.addListener(
      ImageStreamListener(
        (info, synchronousCall) {
          if (mounted) {
            if (_controller.status != AnimationStatus.forward && _controller.status != AnimationStatus.completed) {
              _controller.forward();
            }
          }
        },
        onError: (exception, stackTrace) {
          if (mounted) {
            debugPrint('Error loading image: $exception');
          }
        },
      ),
    );
  }

  @override
  void didUpdateWidget(PokemonImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.detail?.image != oldWidget.detail?.image && widget.detail != null) {
      _controller.reset();
      _startAnimationAfterImageLoad();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double offsetX = widget.height * 0.08;
    final double offsetY = widget.height * 0.04;
    final double scaleX = 1.4;
    final double scaleY = 0.35;
    final double rotate = -0.08;

    // if (widget.isLoading) {
    //   return Center(child: CircularProgressIndicator(color: Colors.white));
    // }

    // if (widget.isFailed) {
    //   return Center(child: ImageAsset(filename: "pokeball_1.png", width: 180, height: 180));
    // }

    if (widget.detail != null) {
      final String cryUrl = widget.detail!.latestCryUrl;
      final bool showVolumeIcon = cryUrl.isNotEmpty;
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.rotate(
              angle: _rotationAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,

                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      bottom: 5,
                      child: Transform(
                        transform: Matrix4.identity()
                          ..translate(offsetX, offsetY)
                          ..rotateZ(rotate)
                          ..scale(scaleX, scaleY),
                        alignment: Alignment.center,
                        child: ColorFiltered(
                          colorFilter: const ColorFilter.mode(Colors.black38, BlendMode.srcIn),
                          child: Image.network(widget.detail!.image, height: widget.height, fit: BoxFit.contain, colorBlendMode: BlendMode.srcIn),
                        ),
                      ),
                    ),

                    Hero(
                      tag: widget.detail!.id,
                      child: Image.network(widget.detail!.image, height: widget.height, fit: BoxFit.contain),
                    ),

                    Positioned(
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4, offset: const Offset(1, 1))],
                        ),
                        child: InkWell(
                          onTap: showVolumeIcon ? _playPokemonCry : null,
                          borderRadius: BorderRadius.circular(widget.height / 2),

                          child: Icon(Icons.volume_up, color: Colors.redAccent.shade700, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

    return const SizedBox();
  }
}

String _getConditionString(EvolutionDetail detail) {
  if (detail.min_level != null) {
    return 'Lv. ${detail.min_level}';
  }
  if (detail.item != null) {
    return detail.item!.name.replaceAll('-', ' ');
  }
  if (detail.trigger.name == 'trade') {
    return 'Trade';
  }
  if (detail.min_happiness != null) {
    return 'High Happiness';
  }
  if (detail.known_move != null) {
    return 'Knows ${detail.known_move!.name.toUpperCase()}';
  }
  return detail.trigger.name.replaceAll('-', ' ');
}

EvolutionItemData _mapSpeciesToItem(Species species, {bool isCondition = false, String? condition}) {
  return EvolutionItemData(name: species.name, pokemonId: species.id, isCondition: isCondition, condition: condition);
}

void _buildEvolutionRowsRecursively(EvolutionChainLink currentEvo, List<List<EvolutionItemData>> accumulator) {
  for (final nextEvoNode in currentEvo.evolves_to) {
    final detail = nextEvoNode.evolution_details.first;
    final conditionText = _getConditionString(detail).toUpperCase();

    final arrowItem = _mapSpeciesToItem(currentEvo.species, isCondition: true, condition: conditionText);

    final nextPokemonItem = _mapSpeciesToItem(nextEvoNode.species);

    final currentPokemonItem = _mapSpeciesToItem(currentEvo.species);

    accumulator.add([currentPokemonItem, arrowItem, nextPokemonItem]);

    _buildEvolutionRowsRecursively(nextEvoNode, accumulator);
  }
}

List<List<EvolutionItemData>> getAllEvolutionRows(EvolutionChainLink chain) {
  final allRows = <List<EvolutionItemData>>[];

  _buildEvolutionRowsRecursively(chain, allRows);
  return allRows;
}

class EvolutionSection extends StatelessWidget {
  final Color color;
  final ScrollController scrollController;
  const EvolutionSection({super.key, required this.color, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EvolutionCubit, EvolutionState>(
      builder: (context, state) {
        if (state.isLoading()) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.isFailed()) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Failed to load evolution data", style: TextStyle(color: Colors.grey.shade400)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    // context.read<EvolutionCubit>().retry();
                  },
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        final evolutionRows = getAllEvolutionRows(state.chain.chain);

        return SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Evolution Chain",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                if (evolutionRows.isEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 40.0),
                    child: Center(child: EvolutionEmptyState(pokemonName: state.chain.chain.species.name)),
                  )
                else
                  ...evolutionRows.map((row) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: EvolutionCard(item: row[0], color: color),
                          ),

                          Expanded(
                            flex: 2,
                            child: _EvolutionArrow(item: row[1], color: color),
                          ),

                          Expanded(
                            flex: 3,
                            child: EvolutionCard(item: row[2], color: color),
                          ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class EvolutionCard extends StatefulWidget {
  final EvolutionItemData item;
  final Color color;

  const EvolutionCard({super.key, required this.item, required this.color});

  @override
  State<EvolutionCard> createState() => _EvolutionCardState();
}

class _EvolutionCardState extends State<EvolutionCard> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(duration: const Duration(seconds: 4), vsync: this)..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              RotationTransition(
                turns: _rotationController,
                child: Opacity(
                  opacity: 0.2,
                  child: ImageAsset(filename: 'pokeball.png', color: widget.color.withOpacity(0.7), width: 72, height: 72),
                ),
              ),

              Image.network(
                "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${widget.item.pokemonId}.png",
                height: 72,
                width: 72,
                fit: BoxFit.contain,
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            widget.item.name.toUpperCase(),
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, color: widget.color),
          ),
        ],
      ),
    );
  }
}

class _EvolutionArrow extends StatelessWidget {
  final EvolutionItemData item;
  final Color color;

  const _EvolutionArrow({required this.item, required this.color});

  @override
  Widget build(BuildContext context) {
    if (item.isCondition && item.condition != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.arrow_forward_rounded, size: 28, color: color),
          const SizedBox(height: 4),
          Text(
            item.condition!,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade600),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  }
}

class MovesSection extends StatelessWidget {
  final PokemonDetail detail;
  final Color primaryColor;
  final ScrollController scrollController;

  const MovesSection({super.key, required this.detail, required this.primaryColor, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final groupedMoves = UtilFunc.groupMovesByMethod(detail.moves);

    final sortedKeys = groupedMoves.keys.toList()
      ..sort((a, b) {
        if (a == 'level-up') return -1;
        if (b == 'level-up') return 1;
        return a.compareTo(b);
      });

    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: sortedKeys.map((method) {
          final moves = groupedMoves[method]!;
          return _MoveGroupTile(title: UtilFunc.formatMethodName(method), moves: moves, primaryColor: primaryColor);
        }).toList(),
      ),
    );
  }
}

class _MoveGroupTile extends StatelessWidget {
  final String title;
  final List<dynamic> moves;
  final Color primaryColor;

  const _MoveGroupTile({required this.title, required this.moves, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(
          '$title (${moves.length})',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
        ),
        iconColor: primaryColor,
        collapsedIconColor: primaryColor.withOpacity(0.7),

        children: moves.map((move) {
          return _MoveDetailRow(moveName: move['name'], level: move['level'], isLevelUp: move['method'] == 'level-up');
        }).toList(),
      ),
    );
  }
}

class _MoveDetailRow extends StatelessWidget {
  final String moveName;
  final int level;
  final bool isLevelUp;

  const _MoveDetailRow({required this.moveName, required this.level, required this.isLevelUp});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (isLevelUp)
            Container(
              width: 30,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(4)),
              child: Text(level.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: isLevelUp ? 10 : 0),
              child: Text(UtilFunc.formatMoveName(moveName), style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),

          const Text('-', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
