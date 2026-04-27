abstract class WatchlistEvent {}

class LoadData extends WatchlistEvent {}

class SelectWatchlist extends WatchlistEvent {
  final int index;
  SelectWatchlist(this.index);
}

class ReorderStocks extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;
  ReorderStocks(this.oldIndex, this.newIndex);
}

class UpdatePrices extends WatchlistEvent {}
