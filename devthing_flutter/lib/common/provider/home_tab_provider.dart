import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_tab_provider.g.dart';

@Riverpod(keepAlive: true)
class HomeTab extends _$HomeTab {
  @override
  int build() {
    return 0;
  }

  void setTab(int index) {
    state = index;
  }

  void reset() {
    state = 0;
  }
}