import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../manager/bible_reader_link_manager.dart';
import '_constants.dart';

class const BibleReaderLaunchFailedDialog(final Exception exception) extends StatelessWidget {
  @override
  build(context) {
    final bibleReader = sl<BibleReaderLinkManager>().linkedBibleReader;
    final bibleReaderName = bibleReader.name;
    var message = bibleReader.isApp ? 'Please ensure the $bibleReaderName app is installed, or try' : 'Try';
    message = '$message choosing another bible reader in settings.';

    return CupertinoAlertDialog(
      title: Text('Failed to launch the $bibleReaderName bible reader'),
      content: Padding(padding: Spacing.all, child: Text('$message\n\n${exception.toString()}'.trim())),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Ok'))],
    );
  }
}
