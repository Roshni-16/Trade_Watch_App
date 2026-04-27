import 'dart:async';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watch/models/stock.dart';
import 'package:trade_watch/models/watchlist.dart';

import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  Timer? timer;

  WatchlistBloc() : super(WatchlistState(watchlists: [], selectedIndex: 0)) {
    on<LoadData>(_loadData);
    on<SelectWatchlist>(_selectWatchlist);
    on<ReorderStocks>(_reorderStocks);
    on<UpdatePrices>(_updatePrices);
  }

  void _loadData(LoadData event, Emitter<WatchlistState> emit) {
    final list1 = [
      Stock(
        name: "Reliance Industries",
        symbol: "RELIANCE",
        price: 2500,
        change: 1.2,
      ),
      Stock(name: "TCS", symbol: "TCS", price: 3500, change: -0.5),
      Stock(name: "Infosys", symbol: "INFY", price: 1500, change: 0.8),
      Stock(name: "HDFC Bank", symbol: "HDFCBANK", price: 1600, change: -0.3),
      Stock(name: "ICICI Bank", symbol: "ICICIBANK", price: 950, change: 1.1),
      Stock(name: "SBI", symbol: "SBIN", price: 600, change: -0.7),
      Stock(name: "Airtel", symbol: "AIRTEL", price: 900, change: 0.6),
      Stock(name: "L&T", symbol: "LT", price: 3200, change: 0.4),
    ];

    final list2 = [
      Stock(name: "Apple", symbol: "AAPL", price: 180, change: 1.2),
      Stock(name: "Tesla", symbol: "TSLA", price: 250, change: -2.3),
      Stock(name: "Amazon", symbol: "AMZN", price: 130, change: 0.5),
      Stock(name: "Google", symbol: "GOOGL", price: 2800, change: 2.1),
      Stock(name: "Microsoft", symbol: "MSFT", price: 330, change: 0.9),
      Stock(name: "Meta", symbol: "META", price: 310, change: -1.4),
      Stock(name: "Netflix", symbol: "NFLX", price: 400, change: 1.7),
    ];

    emit(
      state.copyWith(
        watchlists: [
          Watchlist(name: "Watchlist 1", stocks: list1),
          Watchlist(name: "Watchlist 2", stocks: list2),
        ],
      ),
    );

    timer = Timer.periodic(const Duration(seconds: 2), (_) {
      add(UpdatePrices());
    });
  }

  void _selectWatchlist(SelectWatchlist event, Emitter<WatchlistState> emit) {
    emit(state.copyWith(selectedIndex: event.index));
  }

  void _reorderStocks(ReorderStocks event, Emitter<WatchlistState> emit) {
    final current = state.watchlists[state.selectedIndex];
    final updated = List<Stock>.from(current.stocks);

    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex--;

    final item = updated.removeAt(event.oldIndex);
    updated.insert(newIndex, item);

    final all = List<Watchlist>.from(state.watchlists);
    all[state.selectedIndex] = current.copyWith(stocks: updated);

    emit(state.copyWith(watchlists: all));
  }

  void _updatePrices(UpdatePrices event, Emitter<WatchlistState> emit) {
    final random = Random();

    final updatedLists = state.watchlists.map((watchlist) {
      final updatedStocks = watchlist.stocks.map((stock) {
        final change = (random.nextDouble() * 2 - 1);
        final newPrice = stock.price + change;

        return Stock(
          name: stock.name,
          symbol: stock.symbol,
          price: double.parse(newPrice.toStringAsFixed(2)),
          change: double.parse(change.toStringAsFixed(2)),
        );
      }).toList();

      return watchlist.copyWith(stocks: updatedStocks);
    }).toList();

    emit(state.copyWith(watchlists: updatedLists));
  }

  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }
}
