import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../manager/feed_manager.dart';
import '../manager/feed_tap_manager.dart';
import '_build_context_extension.dart';
import 'bible_reader_launch_failed_dialog.dart';
import 'book_chapter_dialog.dart';
import 'feed_book_chapter.dart';
import 'feed_title_bar.dart';

class const FeedBody(final FeedManager feedManager) extends StatelessWidget {
  Future<void> _handleTap(BuildContext context) async {
    try {
      await sl<FeedTapManager>().handleTap(feedManager);
    } on Exception catch (e) {
      if (context.mounted) context.showDialogWithBlurBackground(BibleReaderLaunchFailedDialog(e));
    }
  }

  @override
  build(context) {
    return InkWell(
      enableFeedback: false,
      key: .new(feedManager.book.key),
      onLongPress: () => context.showDialogWithBlurBackground(BookChapterDialog(feedManager)),
      onTap: () => _handleTap(context),
      child: LayoutBuilder(
        builder: (_, BoxConstraints c) {
          final fontSize = (c.maxWidth < 300 || c.maxHeight < 80) ? 24.0 : 30.0;
          final isTitleVisible = c.maxHeight > 99;
          final progressBackgroundColor = isTitleVisible ? context.colorScheme.surface : Colors.transparent;

          return Column(
            mainAxisSize: .min,
            children: [
              Visibility(visible: isTitleVisible, child: FeedTitleBar(feedManager)),
              LinearProgressIndicator(backgroundColor: progressBackgroundColor, value: feedManager.progress),
              DefaultTextStyle.merge(
                style: .new(fontSize: fontSize),
                child: FeedBookChapter(feedManager),
              ),
            ],
          );
        },
      ),
    );
  }
}
