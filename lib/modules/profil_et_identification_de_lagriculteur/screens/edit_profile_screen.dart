// Écran - Modification du profil et de l'exploitation

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/farmer_provider.dart';
import '../widgets/profile_form.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final ProfileFormController _form;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = context.read<FarmerProvider>();
    _form = ProfileFormController(farmer: p.farmer, farm: p.farm);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_form.validate()) return;
    setState(() => _saving = true);
    final provider = context.read<FarmerProvider>();
    final ok = await _form.saveTo(provider);
    if (!mounted) return;
    setState(() => _saving = false);
    final messenger = ScaffoldMessenger.of(context);
    if (ok) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Profil mis à jour')),
      );
      Navigator.of(context).pop();
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Erreur inconnue')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Modifier le profil'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ProfileForm(controller: _form),
          const SizedBox(height: 8),
          FilledButton.icon(
            key: const Key('edit_profile_save'),
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Enregistrer'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: const Color(0xFF047857),
            ),
          ),
        ],
      ),
    );
  }
}
