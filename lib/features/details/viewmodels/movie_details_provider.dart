// import 'package:cineflix/data/model/movie_model.dart';
// import 'package:cineflix/data/service/download_service.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// final downloadServiceProvider = Provider(
//   (ref) => DownloadService(),
// );

// final movieDetailsProvider =
//     AsyncNotifierProvider<MovieDetailsViewModel, void>(
//   MovieDetailsViewModel.new,
// );

// class MovieDetailsViewModel extends AsyncNotifier<void> {
//   // late DownloadService downloadService;

//   @override
//   Future<void> build() async {
//     // downloadService = ref.watch(downloadServiceProvider);
//   }

//   Future<bool> saveMovie(MovieModel movie) async {
//     state = const AsyncLoading();

//     final result = await AsyncValue.guard(
//       // () => downloadService.saveMovie(movie),
//     );

//     state = result;

//     return !result.hasError;
//   }
// }