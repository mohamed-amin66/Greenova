// Écran - Sécurité : empreinte, code PIN, verrouillage automatique

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/farmer_provider.dart';
import 'change_pin_screen.dart';

class SecuritySettingsScreen extends StatelessWidget {
  const SecuritySettingsScreen({super.key});

  static String formatTimeout(int seconds) =>
      seconds < 60 ? '$seconds s' : '${seconds ~/ 60} min';

  Future<void> _toggleBiometric(BuildContext context, bool value) async {
    final auth = context.read<AuthProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final ok = await auth.setBiometricEnabled(enabled: value);
    if (!ok) {
      messenger.showSnackBar(
        const SnackBar(content: Text("L'empreinte n'a pas pu être activée")),
      );
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Réinitialiser le profil ?'),
        content: const Text(
          'Le profil, les informations de l\'exploitation et le code PIN '
          'seront supprimés de ce téléphone. Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final farmer = context.read<FarmerProvider>();
    await context.read<AuthProvider>().reset();
    farmer.clear();
    if (context.mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Sécurité'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                SwitchListTile(
                  key: const Key('security_biometric_switch'),
                  secondary: const Icon(Icons.fingerprint_rounded),
                  title: const Text('Empreinte digitale'),
                  subtitle: Text(
                    auth.biometricAvailable
                        ? 'Déverrouiller avec le capteur du téléphone'
                        : 'Non disponible (aucun capteur ou aucune empreinte '
                            'enregistrée dans Android)',
                    style: const TextStyle(fontSize: 12),
                  ),
                  value: auth.biometricEnabled,
                  onChanged: auth.biometricAvailable
                      ? (v) => _toggleBiometric(context, v)
                      : null,
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  key: const Key('security_change_pin'),
                  leading: const Icon(Icons.pin_outlined),
                  title: const Text('Changer le code PIN'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ChangePinScreen()),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Verrouillage automatique'),
                  subtitle: const Text(
                    "Après une période d'inactivité",
                    style: TextStyle(fontSize: 12),
                  ),
                  trailing: DropdownButton<int>(
                    key: const Key('security_autolock'),
                    value: AuthProvider.autoLockChoices
                            .contains(auth.autoLockTimeoutSeconds)
                        ? auth.autoLockTimeoutSeconds
                        : null,
                    underline: const SizedBox.shrink(),
                    items: AuthProvider.autoLockChoices
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Text(formatTimeout(s)),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) auth.setAutoLockTimeout(v);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              "Greenova utilise le mécanisme biométrique sécurisé d'Android : "
              "aucune image d'empreinte n'est stockée. Le code PIN est "
              'enregistré sous forme chiffrée (empreinte PBKDF2) sur ce téléphone.',
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            key: const Key('security_reset'),
            onPressed: () => _confirmReset(context),
            icon: const Icon(Icons.delete_forever_outlined, color: Colors.red),
            label: const Text(
              'Réinitialiser le profil',
              style: TextStyle(color: Colors.red),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: Color(0xFFFECACA)),
            ),
          ),
        ],
      ),
    );
  }
}
