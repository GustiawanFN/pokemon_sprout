import 'package:flutter/material.dart';

import 'package:pokemon_sprout/widgets/splash.dart';

class InitialPage extends StatelessWidget {
  const InitialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Layout();
  }
}

class Layout extends StatefulWidget {
  const Layout({super.key});
  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  @override
  void initState() {
    // Future.delayed(const Duration(milliseconds: 2600), () {
    //   RouteHabitat.navigate(context);
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: CircleRevealPage());
  }
}
