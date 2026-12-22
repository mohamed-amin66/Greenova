import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../core/database/app_database.dart';
import '../repositories/observation_history_repository.dart';
import 'plant_dashboard.dart';

class PlantModuleEntry extends StatelessWidget {
  const PlantModuleEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<ObservationHistoryRepository>(
      create: (_) => ObservationHistoryRepository(context.read<AppDatabase>()),
      child: const PlantDashboard(),
    );
  }
}
