import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watch/bloc/watchlist_bloc.dart';
import 'package:trade_watch/bloc/watchlist_event.dart';
import 'package:trade_watch/bloc/watchlist_state.dart';

import 'stock_tile.dart';
import 'edit_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("My Watchlist")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditScreen()),
          );
        },
        child: const Icon(Icons.edit, color: Colors.black),
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          if (state.watchlists.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final selected = state.watchlists[state.selectedIndex].stocks;

          return Column(
            children: [
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.watchlists.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == state.selectedIndex;

                    return GestureDetector(
                      onTap: () {
                        context.read<WatchlistBloc>().add(
                          SelectWatchlist(index),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white : Colors.grey[800],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            state.watchlists[index].name,
                            style: TextStyle(
                              color: isSelected ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: selected.length,
                  itemBuilder: (context, index) {
                    return StockTile(stock: selected[index]);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
