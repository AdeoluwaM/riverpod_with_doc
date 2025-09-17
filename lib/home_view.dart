import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_with_documentation/joke.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Random Code Generator')),
      body: SizedBox.expand(
        child: Consumer(
          builder: (context, ref, child) {
            final randomJoke = ref.watch(randomJokeProvider);
            return Stack(
              alignment: Alignment.center,
              children: [
                if (randomJoke.isRefreshing)
                  (Positioned(child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: LinearProgressIndicator(),
                  ))),
                switch (randomJoke) {
                  AsyncValue(:final value?) => SelectableText(
                    // randomJoke as String,
                    '${value.setup}\n\n'
                    '${value.punchline}',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24),
                  ),
                  // TODO: Handle this case.
                  AsyncLoading<Joke>(value: null) =>
                    CircularProgressIndicator(),
                  // TODO: Handle this case.
                  AsyncError<Joke>(value: null) => Text(
                    'Error Fetching Joke 😩😩😩',
                  ),
                },

                Positioned(
                  bottom: 20,
                  child: ElevatedButton(
                    onPressed: () {
                      ref.invalidate(randomJokeProvider);
                    },
                    child: Text('Get Another Joke'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
