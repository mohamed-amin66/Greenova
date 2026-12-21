// Écran - Création du profil local (premier lancement)
//
// Étapes : 1) profil + exploitation  2) code PIN  3) confirmation du PIN
//          4) empreinte digitale (si le téléphone est compatible)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/farmer_provider.dart';
import '../widgets/pin_pad.dart';
import '../widgets/profile_form.dart';

enum _Step { profile, pin, confirmPin, biometric }

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  late final ProfileFormController _form;
  _Step _step = _Step.profile;
  String? _firstPin;
  String? _pinError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final farmer = context.read<FarmerProvider>();
    _form = ProfileFormController(farmer: farmer.farmer, farm: farmer.farm);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _submitProfile() async {
    FocusScope.of(context).unfocus();
    if (!_form.validate()) return;
    setState(() => _saving = true);
    final ok = await _form.saveTo(context.read<FarmerProvider>());
    if (!mounted) return;
    setState(() {
      _saving = false;
      if (ok) _step = _Step.pin;
    });
  }

  Future<void> _onPin(String pin) async {
    setState(() {
      _firstPin = pin;
      _pinError = null;
      _step = _Step.confirmPin;
    });
  }

  Future<void> _onConfirmPin(String pin) async {
    if (pin != _firstPin) {
      setState(() {
        _firstPin = null;
        _pinError = 'Les codes ne correspondent pas. Recommencez.';
        _step = _Step.pin;
      });
      return;
    }
    final auth = context.read<AuthProvider>();
    if (auth.biometricAvailable) {
      setState(() => _step = _Step.biometric);
    } else {
      await _finish(enableBiometric: false);
    }
  }

  Future<void> _enableBiometric() async {
    final ok = await context.read<AuthProvider>().confirmBiometric();
    if (!mounted) return;
    if (ok) {
      await _finish(enableBiometric: true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Empreinte non reconnue. Réessayez.')),
      );
    }
  }

  Future<void> _finish({required bool enableBiometric}) async {
    final farmerId = context.read<FarmerProvider>().farmer!.id;
    await context.read<AuthProvider>().setupPin(
          _firstPin!,
          farmerId: farmerId,
          enableBiometric: enableBiometric,
        );
    // AuthGate affiche ensuite automatiquement le tableau de bord.
  }

  void _back() {
    setState(() {
      _pinError = null;
      _step = switch (_step) {
        _Step.profile || _Step.pin => _Step.profile,
        _Step.confirmPin || _Step.biometric => _Step.pin,
      };
      _firstPin = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == _Step.profile,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: _step == _Step.profile
              ? null
              : IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: _back,
                ),
          title: Text(
            'Étape ${_step.index + 1} sur ${_totalSteps(context)}',
            style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
          ),
        ),
        body: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: KeyedSubtree(key: ValueKey(_step), child: _body()),
          ),
        ),
      ),
    );
  }

  int _totalSteps(BuildContext context) =>
      context.watch<AuthProvider>().biometricAvailable ? 4 : 3;

  Widget _body() {
    switch (_step) {
      case _Step.profile:
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            const _Header(
              icon: Icons.eco_rounded,
              title: 'Bienvenue sur Greenova',
              subtitle:
                  'Créez votre profil. Vos informations restent sur ce téléphone, '
                  'sans compte en ligne.',
            ),
            const SizedBox(height: 20),
            ProfileForm(controller: _form),
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('setup_continue'),
              onPressed: _saving ? null : _submitProfile,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Continuer'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF047857),
              ),
            ),
          ],
        );
      case _Step.pin:
      case _Step.confirmPin:
        final confirm = _step == _Step.confirmPin;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _Header(
                icon: Icons.lock_outline_rounded,
                title: confirm ? 'Confirmez votre code' : 'Choisissez un code PIN',
                subtitle: confirm
                    ? 'Saisissez à nouveau le même code.'
                    : 'Ce code de 4 chiffres protège Greenova et sert de secours '
                        "si l'empreinte n'est pas disponible.",
              ),
              const SizedBox(height: 32),
              PinPad(
                key: ValueKey(_step),
                errorText: _pinError,
                onCompleted: confirm ? _onConfirmPin : _onPin,
              ),
            ],
          ),
        );
      case _Step.biometric:
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const _Header(
                icon: Icons.fingerprint_rounded,
                title: "Déverrouiller avec l'empreinte ?",
                subtitle:
                    'Votre téléphone est compatible. Greenova utilise le capteur '
                    "sécurisé du système : aucune image d'empreinte n'est enregistrée.",
              ),
              const Spacer(),
              FilledButton.icon(
                key: const Key('setup_enable_biometric'),
                onPressed: _enableBiometric,
                icon: const Icon(Icons.fingerprint_rounded),
                label: const Text("Activer l'empreinte"),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: const Color(0xFF047857),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                key: const Key('setup_skip_biometric'),
                onPressed: () => _finish(enableBiometric: false),
                child: const Text('Plus tard (code PIN uniquement)'),
              ),
            ],
          ),
        );
    }
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF047857).withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 40, color: const Color(0xFF047857)),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}
