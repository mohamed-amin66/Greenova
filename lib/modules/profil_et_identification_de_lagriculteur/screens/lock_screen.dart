// Écran - Verrouillage (empreinte digitale ou code PIN de secours)

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/farmer_provider.dart';
import '../widgets/pin_pad.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String? _error;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    // Ferme le clavier d'un formulaire resté ouvert derrière.
    FocusManager.instance.primaryFocus?.unfocus();
    // Propose l'empreinte dès l'affichage, si elle est activée.
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryBiometric());
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && context.read<AuthProvider>().lockoutUntil != null) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _tryBiometric() async {
    final auth = context.read<AuthProvider>();
    if (!auth.biometricEnabled || auth.isLockedOut) return;
    final ok = await auth.unlockWithBiometric();
    if (!ok && mounted) {
      setState(() => _error = 'Empreinte non reconnue. Utilisez votre code PIN.');
    }
  }

  Future<void> _onPin(String pin) async {
    final auth = context.read<AuthProvider>();
    final result = await auth.unlockWithPin(pin);
    if (!mounted) return;
    setState(() {
      _error = switch (result) {
        PinUnlockResult.success => null,
        PinUnlockResult.wrongPin =>
          'Code incorrect — ${auth.remainingAttempts} essai(s) restant(s)',
        PinUnlockResult.lockedOut => null,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final farmer = context.watch<FarmerProvider>().farmer;
    final lockedOut = auth.isLockedOut;
    final secondsLeft = lockedOut
        ? auth.lockoutUntil!.difference(DateTime.now()).inSeconds + 1
        : 0;

    return Scaffold(
      backgroundColor: const Color(0xFF022C22),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: const Color(0xFF047857),
                  child: Text(
                    farmer?.initials ?? '?',
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  farmer == null ? 'Greenova' : 'Bonjour, ${farmer.firstName}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.lock_rounded, size: 14, color: Color(0xFFA7F3D0)),
                    SizedBox(width: 6),
                    Text(
                      'Application verrouillée',
                      style: TextStyle(color: Color(0xFFA7F3D0), fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Text(
                  lockedOut
                      ? 'Trop de tentatives. Réessayez dans $secondsLeft s.'
                      : 'Saisissez votre code PIN',
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                ),
                const SizedBox(height: 16),
                PinPad(
                  dark: true,
                  enabled: !lockedOut,
                  errorText: lockedOut ? null : _error,
                  onCompleted: _onPin,
                  extraAction: auth.biometricEnabled
                      ? IconButton(
                          key: const Key('lock_biometric'),
                          tooltip: 'Empreinte digitale',
                          iconSize: 34,
                          onPressed: lockedOut ? null : _tryBiometric,
                          icon: const Icon(
                            Icons.fingerprint_rounded,
                            color: Color(0xFF10B981),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
