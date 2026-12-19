// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import 'explore_screen.dart';
import 'find_ride_screen.dart';
import 'my_rides_screen.dart';
import 'offer_ride_screen.dart';
import 'profile_screen.dart';

/// Primary 5-tab navigation shell for SAFAR.
class MainShell extends StatelessWidget {
  final SafarAppState appState;

  const MainShell({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final screens = [
          ExploreScreen(appState: appState),
          OfferRideScreen(appState: appState),
          FindRideScreen(appState: appState),
          MyRidesScreen(appState: appState),
          ProfileScreen(appState: appState),
        ];

        return Scaffold(
          body: IndexedStack(
            index: appState.currentTabIndex,
            children: screens,
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: SafarColors.borderSubtle),
              ),
            ),
            child: NavigationBar(
              selectedIndex: appState.currentTabIndex,
              onDestinationSelected: appState.setTabIndex,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore_rounded),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.add_circle_outline_rounded),
                  selectedIcon: Icon(Icons.add_circle_rounded),
                  label: 'Offer Ride',
                ),
                NavigationDestination(
                  icon: Icon(Icons.search_rounded),
                  selectedIcon: Icon(Icons.manage_search_rounded),
                  label: 'Find Ride',
                ),
                NavigationDestination(
                  icon: Icon(Icons.directions_car_outlined),
                  selectedIcon: Icon(Icons.directions_car_rounded),
                  label: 'My Rides',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded),
                  selectedIcon: Icon(Icons.person_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
