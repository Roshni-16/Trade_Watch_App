import 'package:trade_watch/models/watchlist.dart';

class WatchlistState {
  final List<Watchlist> watchlists;
  final int selectedIndex;

  WatchlistState({required this.watchlists, required this.selectedIndex});

  WatchlistState copyWith({List<Watchlist>? watchlists, int? selectedIndex}) {
    return WatchlistState(
      watchlists: watchlists ?? this.watchlists,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
