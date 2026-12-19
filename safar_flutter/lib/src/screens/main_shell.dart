// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import 'explore_screen.dart';
import 'find_ride_screen.dart';
import 'my_rides_screen.dart';
import 'offer_ride_screen.dart';
import 'profile_screen.dart';

/// Adaptive 5-tab navigation shell fitting mobile, tablet, and desktop systems:
/// Explore, Offer Ride, Find Ride, My Rides, Profile.
/// - Compact screens (< 840px): bottom 64px NavigationBar.
/// - Wide desktop/tablet screens (>= 840px): left NavigationRail.
class MainShell extends StatelessWidget {
  final SafarAppState appState;

  const MainShell({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final safeIndex = appState.currentTabIndex.clamp(0, 4);
        final screens = [
          ExploreScreen(appState: appState),
          OfferRideScreen(appState: appState),
          FindRideScreen(appState: appState),
          MyRidesScreen(appState: appState),
          ProfileScreen(appState: appState),
        ];

        return LayoutBuilder(
          builder: (context, constraints) {
            final useRail = constraints.maxWidth >= 840;
            final bodyStack = IndexedStack(
              index: safeIndex,
              children: screens,
            );

            if (useRail) {
              return Scaffold(
                backgroundColor: SafarColors.bgDeep,
                body: Row(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: SafarColors.bgSurface,
                        border: Border(
                          right: BorderSide(
                            color: SafarColors.borderSubtle,
                            width: 1,
                          ),
                        ),
                      ),
                      child: NavigationRail(
                        backgroundColor: SafarColors.bgSurface,
                        selectedIndex: safeIndex,
                        onDestinationSelected: appState.setTabIndex,
                        labelType: NavigationRailLabelType.all,
                        indicatorColor: SafarColors.emeraldSoft,
                        selectedIconTheme: const IconThemeData(
                          color: SafarColors.emerald,
                          size: 20,
                        ),
                        unselectedIconTheme: const IconThemeData(
                          color: SafarColors.textMuted,
                          size: 20,
                        ),
                        selectedLabelTextStyle: const TextStyle(
                          color: SafarColors.emerald,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelTextStyle: const TextStyle(
                          color: SafarColors.textMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        leading: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: SafarLogoMark(size: 32),
                        ),
                        destinations: const [
                          NavigationRailDestination(
                            icon: Icon(LucideIcons.compass),
                            label: Text('Explore'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(LucideIcons.circlePlus),
                            label: Text('Offer Ride'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(LucideIcons.search),
                            label: Text('Find Ride'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(LucideIcons.car),
                            label: Text('My Rides'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(LucideIcons.user),
                            label: Text('Profile'),
                          ),
                        ],
                      ),
                    ),
                    Expanded(child: bodyStack),
                  ],
                ),
              );
            }

            return Scaffold(
              backgroundColor: SafarColors.bgDeep,
              body: bodyStack,
              bottomNavigationBar: Container(
                decoration: const BoxDecoration(
                  color: SafarColors.bgSurface,
                  border: Border(
                    top: BorderSide(color: SafarColors.borderSubtle, width: 1),
                  ),
                ),
                child: NavigationBar(
                  height: 64,
                  selectedIndex: safeIndex,
                  onDestinationSelected: appState.setTabIndex,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(LucideIcons.compass, size: 20),
                      selectedIcon: Icon(
                        LucideIcons.compass,
                        size: 20,
                        color: SafarColors.emerald,
                      ),
                      label: 'Explore',
                    ),
                    NavigationDestination(
                      icon: Icon(LucideIcons.circlePlus, size: 20),
                      selectedIcon: Icon(
                        LucideIcons.circlePlus,
                        size: 20,
                        color: SafarColors.emerald,
                      ),
                      label: 'Offer Ride',
                    ),
                    NavigationDestination(
                      icon: Icon(LucideIcons.search, size: 20),
                      selectedIcon: Icon(
                        LucideIcons.search,
                        size: 20,
                        color: SafarColors.emerald,
                      ),
                      label: 'Find Ride',
                    ),
                    NavigationDestination(
                      icon: Icon(LucideIcons.car, size: 20),
                      selectedIcon: Icon(
                        LucideIcons.car,
                        size: 20,
                        color: SafarColors.emerald,
                      ),
                      label: 'My Rides',
                    ),
                    NavigationDestination(
                      icon: Icon(LucideIcons.user, size: 20),
                      selectedIcon: Icon(
                        LucideIcons.user,
                        size: 20,
                        color: SafarColors.emerald,
                      ),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
