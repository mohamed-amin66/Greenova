// Écran - Consultation du profil (onglet « Profil »)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
        Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: const Color(0xFF047857),
                child: Text(
                  farmer.initials,
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                farmer.fullName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              if (farm != null) ...[
                const SizedBox(height: 2),
                Text(
                  farm.name,
                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        const _Label('INFORMATIONS PERSONNELLES'),
        _Card(
          children: [
            _InfoRow(Icons.person_outline_rounded, 'Nom complet', farmer.fullName),
            _InfoRow(Icons.phone_outlined, 'Téléphone', farmer.phone),
            _InfoRow(Icons.alternate_email_rounded, 'E-mail', farmer.email),
          ],
        ),
        const SizedBox(height: 20),
        const _Label('EXPLOITATION'),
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
        const _Label('PARAMÈTRES'),
        _Card(
          children: [
            ListTile(
              key: const Key('profile_edit'),
              leading: const Icon(Icons.edit_outlined, color: Color(0xFF64748B)),
              title: const Text('Modifier le profil', style: TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              ),
            ),
            const Divider(height: 1, indent: 56),
            ListTile(
              key: const Key('profile_security'),
              leading: const Icon(Icons.shield_outlined, color: Color(0xFF64748B)),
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
              leading: const Icon(Icons.lock_outline_rounded, color: Color(0xFF047857)),
              title: const Text(
                'Verrouiller maintenant',
                style: TextStyle(fontSize: 14, color: Color(0xFF047857)),
              ),
              onTap: auth.lock,
            ),
          ],
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF64748B),
            letterSpacing: 1,
          ),
        ),
      );
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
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
        leading: Icon(icon, color: const Color(0xFF64748B), size: 20),
        title: Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
        ),
        subtitle: Text(
          value ?? 'Non renseigné',
          style: TextStyle(
            fontSize: 14,
            color: value == null ? const Color(0xFF94A3B8) : const Color(0xFF0F172A),
            fontWeight: FontWeight.w500,
          ),
        ),
      );
}
