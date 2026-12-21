// Écran - Consultation du profil (onglet « Profil »)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/field_art.dart';
import '../providers/auth_provider.dart';
import '../providers/farmer_provider.dart';
import 'edit_profile_screen.dart';
import 'security_settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FarmerProvider>();
    final auth = context.watch<AuthProvider>();
    final farmer = provider.farmer;
    final farm = provider.farm;

    if (farmer == null) {
      return const Center(child: Text('Aucun profil enregistré'));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FieldBanner(
          height: 170,
          borderRadius: leafRadius(32, 10),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: GreenovaColors.wheat,
                  ),
                  child: CircleAvatar(
                    radius: 32,
                    backgroundColor: GreenovaColors.forest,
                    child: Text(
                      farmer.initials,
                      style: AppTheme.display(22, color: GreenovaColors.wheatLight),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        farmer.fullName,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.display(22, color: Colors.white),
                      ),
                      if (farm != null)
                        Text(
                          farm.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: GreenovaColors.wheatLight,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const SectionLabel('INFORMATIONS PERSONNELLES'),
        _Card(
          children: [
            _InfoRow(Icons.person_outline_rounded, 'Nom complet', farmer.fullName),
            _InfoRow(Icons.phone_outlined, 'Téléphone', farmer.phone),
            _InfoRow(Icons.alternate_email_rounded, 'E-mail', farmer.email),
          ],
        ),
        const SizedBox(height: 20),
        const SectionLabel('EXPLOITATION'),
        _Card(
          children: [
            _InfoRow(Icons.agriculture_outlined, 'Nom', farm?.name),
            _InfoRow(Icons.place_outlined, 'Localisation', farm?.location),
            _InfoRow(
              Icons.square_foot_rounded,
              'Superficie',
              farm?.totalArea == null ? null : '${farm!.totalArea} ha',
            ),
            _InfoRow(Icons.category_outlined, 'Type', farm?.type),
            if (farm?.notes != null)
              _InfoRow(Icons.notes_rounded, 'Remarques', farm!.notes),
          ],
        ),
        const SizedBox(height: 20),
        const SectionLabel('PARAMÈTRES'),
        _Card(
          children: [
            ListTile(
              key: const Key('profile_edit'),
              leading: const Icon(Icons.edit_outlined, color: GreenovaColors.inkMuted),
              title: const Text('Modifier le profil', style: TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              ),
            ),
            const Divider(height: 1, indent: 56),
            ListTile(
              key: const Key('profile_security'),
              leading: const Icon(Icons.shield_outlined, color: GreenovaColors.inkMuted),
              title: const Text('Sécurité et verrouillage', style: TextStyle(fontSize: 14)),
              subtitle: Text(
                auth.biometricEnabled ? 'Empreinte + code PIN' : 'Code PIN',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SecuritySettingsScreen()),
              ),
            ),
            const Divider(height: 1, indent: 56),
            ListTile(
              key: const Key('profile_lock_now'),
              leading: const Icon(Icons.lock_outline_rounded, color: GreenovaColors.terracotta),
              title: const Text(
                'Verrouiller maintenant',
                style: TextStyle(fontSize: 14, color: GreenovaColors.terracotta, fontWeight: FontWeight.w600),
              ),
              onTap: auth.lock,
            ),
          ],
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
        color: GreenovaColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: leafRadius(26, 8),
          side: const BorderSide(color: GreenovaColors.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) => ListTile(
        dense: true,
        leading: Icon(icon, color: GreenovaColors.leaf, size: 20),
        title: Text(
          label,
          style: const TextStyle(fontSize: 12, color: GreenovaColors.inkMuted),
        ),
        subtitle: Text(
          value ?? 'Non renseigné',
          style: TextStyle(
            fontSize: 14,
            color: value == null ? GreenovaColors.inkMuted : GreenovaColors.ink,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
}
