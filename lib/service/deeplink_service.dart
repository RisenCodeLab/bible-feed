import 'package:app_links/app_links.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import 'toast_service.dart';

@lazySingleton
class DeepLinkService(final ToastService _toastService) with ChangeNotifier {
  this {
    AppLinks().uriLinkStream.listen(
      (uriIn) {
        uri = uriIn;
        notifyListeners();
      },
      onError: (err) {
        _toastService.showError(err.toString());
      },
    );
  }

  // ignore: avoid-late-keyword, guaranteed to be set before notifyListeners() is called
  late Uri uri;
}
