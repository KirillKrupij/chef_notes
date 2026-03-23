import 'dart:async';

enum NavBarItem { home, stats, settings }

extension StringData on NavBarItem {
  String get iconSrc => 'assets/icons/menu/$name.svg';
}

class NavigatorBloc {
  final _navBarController = StreamController<NavBarItem>.broadcast();

  Stream<NavBarItem> get itemStream => _navBarController.stream;
  NavBarItem defaultItem = NavBarItem.home;

  void pickItem(NavBarItem item) {
    _navBarController.sink.add(item);
  }

  void dispose() {
    _navBarController.close();
  }
}
