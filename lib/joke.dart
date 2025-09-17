import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Joke {
  Joke({
    required this.type,
    required this.setup,
    required this.punchline,
    required this.id,
  });

  final String type;
  final String setup;
  final String punchline;
  final int id;

  factory Joke.fromJson(Map<String, Object?> json) {
    return Joke(
      type: json['type']! as String,
      setup: json['setup']! as String,
      punchline: json['punchline']! as String,
      id: json['id']! as int,
    );
  }
}

/*
* This class is created as the joke repository
* */
class JokeRepository {
  final dio = Dio();

  Future<Joke> fetchRandomJoke() async {
    // final responce = await Dio().get<Map<String, Object?>>('https://official-joke-api.appspot.com/random_joke',);
    final response = await dio.get<Map<String, Object?>>(
      'https://official-joke-api.appspot.com/random_joke',
    );
    return Joke.fromJson(response.data!);
  }
}

// final randomJokeProvider = FutureProvider<Joke>((ref) async {
//   return fetchRandomJoke();
// });


final jokeRepositoryProvider = Provider((ref) => JokeRepository());

final randomJokeProvider = FutureProvider<Joke>((ref) async {
  return ref.read(jokeRepositoryProvider).fetchRandomJoke();
  /*
  The code below could use instead of the single return line above.
  // final repo = ref.read(jokeRepositoryProvider);
  // return repo.fetchRandomJoke();
   */
});