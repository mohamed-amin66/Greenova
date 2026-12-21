// Widgets - Contrôle d'accès à l'application (Module 3)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/farmer_provider.dart';
import '../screens/lock_screen.dart';
import '../screens/profile_setup_screen.dart';

/// Écran d'accueil de l'app : chargement → création du profil → [child].
class AuthGate extends StatelessWidget {
  const AuthGate({super.key, required this.child, required this.splash});

  /// Contenu principal, affiché une fois le profil créé.
  final Widget child;

  /// Affiché pendant le chargement des données locales.
  final Widget splash;

  @override
  Widget build(BuildContext context) {
    final farmer = context.watch<FarmerProvider>();
    final auth = context.watch<AuthProvider>();
    if (!farmer.isLoaded || !auth.isLoaded) return splash;
    if (!auth.isConfigured) return const ProfileSetupScreen();
    return child;
  }
}

/// À placer dans `MaterialApp.builder` : affiche l'écran de verrouillage
/// par-dessus toute l'application (y compris les pages ouvertes).
class LockOverlay extends StatelessWidget {
  const LockOverlay({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final locked = context.select<AuthProvider, bool>((a) => a.isLocked);
    // Structure toujours identique : le Navigator (et les pages ouvertes)
    // n'est pas recréé quand on verrouille / déverrouille.
    return Stack(
      children: [
        ExcludeSemantics(
          excluding: locked,
          child: IgnorePointer(
            ignoring: locked,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
        if (locked)
          Positioned.fill(
            // Overlay propre pour les infobulles (hors du Navigator principal).
            child: Overlay(
              initialEntries: [
                OverlayEntry(builder: (_) => const LockScreen()),
              ],
            ),
          ),
      ],
    );
  }
}
