import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/pages/comunes/inicio/inicio.dart';
import 'package:menestral/pages/estadisticas/estadisticas.dart';
import 'package:menestral/pages/ordenTrabajo/orden_trabajo_nueva.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 1100;
    final bgColor = isWide ? AppColors.gray.c900 : Colors.white;
    final actionColor = isWide 
      ? AppColors.darkSemantics.text.secondary 
      : AppColors.semantics.surface.action;
    final secondaryColor = isWide 
      ? AppColors.darkSemantics.text.secondary 
      : AppColors.semantics.text.secondary;
    
    return PersistentTabView(
      navBarBuilder: (navBarConfig) => Style10BottomNavBar(
        navBarConfig: navBarConfig,
        height: 60,
        navBarDecoration: NavBarDecoration(
          color: bgColor,
          boxShadow: [
            BoxShadow(
              color: isWide ? Colors.black45 : Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
      ),
      tabs: [
        PersistentTabConfig(
          screen: const InicioPage(),
          item: ItemConfig(
            activeForegroundColor: actionColor,
            inactiveForegroundColor: secondaryColor,
            icon: const Icon(CupertinoIcons.home),
            title: "Inicio",
          ),
        ),
        PersistentTabConfig(
          screen: const OrdenTrabajoNueva(),
          item: ItemConfig(
            activeForegroundColor: actionColor,
            inactiveForegroundColor: secondaryColor,
            icon: const Icon(CupertinoIcons.plus),
            title: "Nuevo",
          ),
        ),
        PersistentTabConfig(
          screen: const Estadisticas(),
          item: ItemConfig(
            activeForegroundColor: actionColor,
            inactiveForegroundColor: secondaryColor,
            icon: const Icon(CupertinoIcons.chart_bar),
            title: "Estadísticas",
          ),
        ),
        
      ],
    );
  }
}
