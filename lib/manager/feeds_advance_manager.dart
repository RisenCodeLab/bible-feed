import 'package:dartx/dartx.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../model/feeds_advance_state.dart';
import '../service/date_time_service.dart';
import 'feed_advance_manager.dart';
import 'feed_manager.dart';
import 'feeds_manager.dart';

@lazySingleton
class FeedsAdvanceManager(
  final DateTimeService _dateTimeService,
  final FeedAdvanceManager _feedAdvanceManager,
  final FeedsManager _feedsManager,
) with ChangeNotifier {
  FeedsAdvanceState advance() {
    for (FeedManager fm in _feedsManager.feedManagers) {
      _feedAdvanceManager.advance(fm);
    }
    notifyListeners();
    return .listsAdvanced;
  }

  FeedsAdvanceState maybeAdvance() {
    if (!_feedsManager.areChaptersRead) return .notAllRead;
    final lastDateModified = _feedsManager.lastModifiedFeed?.dateModified;
    if (lastDateModified == null) return .notAllRead;
    if (_dateTimeService.now.date.isAfter(lastDateModified.date)) return advance();
    return .allReadAwaitingTomorrow;
  }
}
