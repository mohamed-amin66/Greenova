// Widget - Clavier numérique de saisie du code PIN

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../services/pin_service.dart';

class PinPad extends StatefulWidget {
  const PinPad({
    super.key,
    required this.onCompleted,
    this.errorText,
    this.enabled = true,
    this.extraAction,
    this.dark = false,
  });

  /// Appelé quand les [PinService.pinLength] chiffres sont saisis.
  final Future<void> Function(String pin) onCompleted;
  final String? errorText;
  final bool enabled;

  /// Bouton optionnel en bas à gauche (ex. empreinte digitale).
  final Widget? extraAction;

  /// Couleurs claires sur fond sombre (écran de verrouillage).
  final bool dark;

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _value = '';
  bool _busy = false;

  Color get _fg => widget.dark ? Colors.white : GreenovaColors.ink;
  Color get _muted =>
      widget.dark ? GreenovaColors.inkMuted : GreenovaColors.inkMuted;

  Future<void> _press(String digit) async {
    if (!widget.enabled || _busy || _value.length >= PinService.pinLength) {
      return;
    }
    setState(() => _value += digit);
    if (_value.length == PinService.pinLength) {
      _busy = true;
      final pin = _value;
      try {
        await widget.onCompleted(pin);
      } finally {
        if (mounted) {
          setState(() {
            _value = '';
            _busy = false;
          });
        }
      }
    }
  }

  void _backspace() {
    if (_value.isEmpty || _busy) return;
    setState(() => _value = _value.substring(0, _value.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final accent =
        widget.dark ? GreenovaColors.wheat : GreenovaColors.forest;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          key: const Key('pin_dots'),
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(PinService.pinLength, (i) {
            final filled = i < _value.length;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? accent : Colors.transparent,
                border: Border.all(color: filled ? accent : _muted, width: 2),
              ),
            );
          }),
        ),
        SizedBox(
          height: 36,
          child: Center(
            child: widget.errorText == null
                ? null
                : Text(
                    widget.errorText!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: GreenovaColors.danger,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
        ])
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map(_digitKey).toList(),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 80,
              height: 72,
              child: Center(child: widget.extraAction),
            ),
            _digitKey('0'),
            SizedBox(
              width: 80,
              height: 72,
              child: IconButton(
                key: const Key('pin_backspace'),
                tooltip: 'Effacer',
                onPressed: _backspace,
                icon: Icon(Icons.backspace_outlined, color: _muted),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _digitKey(String digit) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: SizedBox(
        width: 68,
        height: 60,
        child: Material(
          color: widget.dark
              ? Colors.white.withValues(alpha: 0.08)
              : GreenovaColors.parchment,
          shape: const CircleBorder(),
          child: InkWell(
            key: Key('pin_key_$digit'),
            customBorder: const CircleBorder(),
            onTap: widget.enabled ? () => _press(digit) : null,
            child: Center(
              child: Text(
                digit,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: widget.enabled ? _fg : _muted,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
