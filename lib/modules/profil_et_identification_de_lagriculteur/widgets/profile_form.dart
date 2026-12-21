// Widget - Formulaire du profil agriculteur + exploitation

import 'package:flutter/material.dart';

import '../models/farmer_models.dart';
import '../providers/farmer_provider.dart';

/// Contrôleurs du formulaire, pré-remplis depuis un profil existant.
class ProfileFormController {
  ProfileFormController({Farmer? farmer, Farm? farm})
      : firstName = TextEditingController(text: farmer?.firstName ?? ''),
        lastName = TextEditingController(text: farmer?.lastName ?? ''),
        phone = TextEditingController(text: farmer?.phone ?? ''),
        email = TextEditingController(text: farmer?.email ?? ''),
        farmName = TextEditingController(text: farm?.name ?? ''),
        location = TextEditingController(text: farm?.location ?? ''),
        area = TextEditingController(
          text: farm?.totalArea == null ? '' : _formatArea(farm!.totalArea!),
        ),
        type = TextEditingController(text: farm?.type ?? ''),
        notes = TextEditingController(text: farm?.notes ?? '');

  final formKey = GlobalKey<FormState>();
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController farmName;
  final TextEditingController location;
  final TextEditingController area;
  final TextEditingController type;
  final TextEditingController notes;

  bool validate() => formKey.currentState?.validate() ?? false;

  Future<bool> saveTo(FarmerProvider provider) => provider.saveProfile(
        firstName: firstName.text,
        lastName: lastName.text,
        phone: phone.text,
        email: email.text,
        farmName: farmName.text,
        farmLocation: location.text,
        farmArea: parseArea(area.text),
        farmType: type.text,
        farmNotes: notes.text,
      );

  static double? parseArea(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  static String _formatArea(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  void dispose() {
    for (final c in [
      firstName,
      lastName,
      phone,
      email,
      farmName,
      location,
      area,
      type,
      notes,
    ]) {
      c.dispose();
    }
  }
}

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key, required this.controller});

  final ProfileFormController controller;

  static const farmTypes = [
    'Maraîchage',
    'Céréales',
    'Arboriculture',
    'Oléiculture',
    'Élevage',
    'Polyculture',
  ];

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Form(
      key: c.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SectionTitle('AGRICULTEUR'),
          _field(
            key: 'field_first_name',
            controller: c.firstName,
            label: 'Prénom *',
            icon: Icons.person_outline_rounded,
            validator: _required('le prénom'),
          ),
          _field(
            key: 'field_last_name',
            controller: c.lastName,
            label: 'Nom *',
            icon: Icons.badge_outlined,
            validator: _required('le nom'),
          ),
          _field(
            key: 'field_phone',
            controller: c.phone,
            label: 'Téléphone',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) return null;
              return RegExp(r'^\+?[0-9 ]{6,20}$').hasMatch(t)
                  ? null
                  : 'Numéro invalide';
            },
          ),
          _field(
            key: 'field_email',
            controller: c.email,
            label: 'E-mail',
            icon: Icons.alternate_email_rounded,
            keyboardType: TextInputType.emailAddress,
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) return null;
              return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)
                  ? null
                  : 'Adresse e-mail invalide';
            },
          ),
          const SizedBox(height: 8),
          const _SectionTitle('EXPLOITATION'),
          _field(
            key: 'field_farm_name',
            controller: c.farmName,
            label: "Nom de l'exploitation *",
            icon: Icons.agriculture_outlined,
            validator: _required("le nom de l'exploitation"),
          ),
          _field(
            key: 'field_location',
            controller: c.location,
            label: 'Localisation (ville, région)',
            icon: Icons.place_outlined,
          ),
          _field(
            key: 'field_area',
            controller: c.area,
            label: 'Superficie totale (hectares)',
            icon: Icons.square_foot_rounded,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) return null;
              final value = ProfileFormController.parseArea(t);
              return (value == null || value < 0)
                  ? 'Superficie invalide'
                  : null;
            },
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextFormField(
              key: const Key('field_type'),
              controller: c.type,
              textInputAction: TextInputAction.next,
              decoration: _decoration(
                "Type d'exploitation",
                Icons.category_outlined,
              ).copyWith(
                suffixIcon: PopupMenuButton<String>(
                  tooltip: 'Choisir un type',
                  icon: const Icon(Icons.arrow_drop_down_rounded),
                  onSelected: (v) => c.type.text = v,
                  itemBuilder: (_) => farmTypes
                      .map((t) => PopupMenuItem(value: t, child: Text(t)))
                      .toList(),
                ),
              ),
            ),
          ),
          _field(
            key: 'field_notes',
            controller: c.notes,
            label: 'Remarques',
            icon: Icons.notes_rounded,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  static FormFieldValidator<String> _required(String what) =>
      (v) => (v == null || v.trim().isEmpty) ? 'Veuillez saisir $what' : null;

  Widget _field({
    required String key,
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    FormFieldValidator<String>? validator,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        key: Key(key),
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines,
        textInputAction:
            maxLines == 1 ? TextInputAction.next : TextInputAction.newline,
        decoration: _decoration(label, icon),
      ),
    );
  }

  static InputDecoration _decoration(String label, IconData icon) =>
      InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 4),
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
}
