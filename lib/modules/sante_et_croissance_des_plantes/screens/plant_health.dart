import 'package:material_ui/material_ui.dart';

const healthLabels = {
  'healthy': 'Saine',
  'sick': 'Malade',
  'treated': 'Traitée',
  'unknown': 'Non évaluée'
};

class HealthField extends StatelessWidget {
  const HealthField(this.status, this.onChanged, {super.key});
  final String status;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
      initialValue: status,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'État sanitaire'),
      items: [
        for (final key in {...healthLabels.keys, status})
          DropdownMenuItem(value: key, child: Text(healthLabels[key] ?? key))
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      });
}
