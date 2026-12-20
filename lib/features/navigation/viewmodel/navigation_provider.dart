import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavigationNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void changeIndex(int index) {
    state = index;
  }
} 

final bottomNavigationProvider =  NotifierProvider<BottomNavigationNotifier, int>(
      BottomNavigationNotifier.new,
    );
