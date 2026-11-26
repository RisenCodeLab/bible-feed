import 'package:material_ui/material_ui.dart';

import '_build_context_extension.dart';
import '_constants.dart';
import 'settings.dart';

class SettingsIconButton extends StatelessWidget {
  @override
  build(BuildContext context) => IconButton(
    key: const .new('settingsIconButton'), // for generate screenshots
    icon: const Icon(Icons.settings, size: Constants.appbarIconSize),
    tooltip: 'Open settings',
    onPressed: () => context.navigateTo(Settings()),
  );
}
