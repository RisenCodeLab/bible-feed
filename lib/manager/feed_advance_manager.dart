import 'package:injectable/injectable.dart';

import 'chapter_split_manager.dart';
import 'feed_manager.dart';

@lazySingleton
class FeedAdvanceManager(final ChapterSplitManager _chapterSplitManager) {
  void advance(FeedManager feedManager) {
    final feed = feedManager.feed;
    assert(feed.isRead);
    var bookIndex = feedManager.bookIndex;
    var chapter = feed.chapter;
    final verse = _chapterSplitManager.getNextVerse(feed);
    if (verse == 1 && ++chapter > feedManager.book.chapterCount) {
      bookIndex = (feedManager.bookIndex + 1) % feedManager.readingList.length;
      chapter = 1;
    }
    feedManager.setBookChapterVerse(bookIndex, chapter, verse);
  }
}
