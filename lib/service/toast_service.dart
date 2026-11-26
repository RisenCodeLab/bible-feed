import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

@lazySingleton
class ToastService {
  void _showToast({required String msg, required Color backgroundColor}) {
    final toastTimeSecs = 5;
    Fluttertoast.showToast(
      backgroundColor: backgroundColor,
      msg: msg,
      textColor: Colors.white,
      timeInSecForIosWeb: toastTimeSecs,
      toastLength: .LENGTH_LONG,
    );
  }

  void showError(String msg) {
    _showToast(msg: msg, backgroundColor: Colors.red);
  }

  void showOk(String msg) {
    _showToast(msg: msg, backgroundColor: Colors.green);
  }
}
