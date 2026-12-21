// Écran - Changement du code PIN

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/pin_pad.dart';

enum _PinStep { current, next, confirm }

class ChangePinScreen extends StatefulWidget {
  const ChangePinScreen({super.key});

  @override
  State<ChangePinScreen> createState() => _ChangePinScreenState();
}

class _ChangePinScreenState extends State<ChangePinScreen> {
  _PinStep _step = _PinStep.current;
  String? _current;
  String? _next;
  String? _error;

  Future<void> _onPin(String pin) async {
    final auth = context.read<AuthProvider>();
    switch (_step) {
      case _PinStep.current:
        if (!auth.verifyPin(pin)) {
          setState(() => _error = 'Code actuel incorrect');
          return;
        }
        setState(() {
          _current = pin;
          _error = null;
          _step = _PinStep.next;
        });
      case _PinStep.next:
        setState(() {
          _next = pin;
          _step = _PinStep.confirm;
        });
      case _PinStep.confirm:
        if (pin != _next) {
          setState(() {
            _error = 'Les codes ne correspondent pas';
            _next = null;
            _step = _PinStep.next;
          });
          return;
        }
        final ok = await auth.changePin(currentPin: _current!, newPin: pin);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(ok ? 'Code PIN modifié' : 'Échec de la modification'),
          ),
        );
        Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (_step) {
      _PinStep.current => 'Saisissez votre code actuel',
      _PinStep.next => 'Choisissez un nouveau code',
      _PinStep.confirm => 'Confirmez le nouveau code',
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Changer le code PIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 28),
                PinPad(
                  key: ValueKey(_step),
                  errorText: _error,
                  onCompleted: _onPin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
