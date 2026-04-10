import 'package:flutter/cupertino.dart';

import '../locator.dart';
import '../services/api_services.dart';

enum ViewState { idle, busy }

class BaseProvider extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  ApiService api = locator<ApiService>();
  ViewState get state => _state;
  bool _isDisposed = false;

  void setState(ViewState viewState) {
    _state = viewState;
    customNotify();
  }

  void customNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  bool isLoading = false;

  void updateIsLoading(bool val) {
    isLoading = val;
    customNotify();
  }
}
