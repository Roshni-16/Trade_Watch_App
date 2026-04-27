import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watch/bloc/watchlist_bloc.dart';
import 'package:trade_watch/bloc/watchlist_event.dart';
import 'package:trade_watch/bloc/watchlist_state.dart';

import 'stock_tile.dart';

class EditScreen extends StatelessWidget {
  const EditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Edit Watchlist"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Done", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          final selected = state.watchlists[state.selectedIndex].stocks;

          return ReorderableListView.builder(
            itemCount: selected.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                ReorderStocks(oldIndex, newIndex),
              );
            },
            itemBuilder: (context, index) {
              return StockTile(
                key: ValueKey(selected[index].symbol),
                stock: selected[index],
              );
            },
          );
        },
      ),
    );
  }
}
