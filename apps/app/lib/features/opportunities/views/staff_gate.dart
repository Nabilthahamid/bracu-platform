import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';

/// Shows [child] only to staff. Anyone else sees "staff only" and [onStaff] is never called, so
/// no staff call is made. (The server also refuses every staff call.)
class StaffGate extends ConsumerStatefulWidget {
  const StaffGate({super.key, required this.title, required this.child, required this.onStaff});
  final String title;
  final Widget child;
  final void Function(WidgetRef ref) onStaff;

  @override
  ConsumerState<StaffGate> createState() => _StaffGateState();
}

class _StaffGateState extends ConsumerState<StaffGate> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final roles = await ref.read(myRolesProvider.future);
      if (hasStaffRole(roles) && mounted) widget.onStaff(ref);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final roles = ref.watch(myRolesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: switch (roles) {
        AsyncData(:final value) when hasStaffRole(value) => widget.child,
        AsyncData() || AsyncError() => Center(child: Text(l.staffOnly, key: const Key('staffOnly'))),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
