// import 'package:cineflix/data/service/downold_service.dart';
// import 'package:cineflix/features/downold/viewmodels/downold_provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cineflix/data/model/movie_model.dart';

// final downloadServiceProvider = Provider<DownoldService>((ref) {
//   return DownoldService();
// });


// class MovieDetailsViewModel extends AsyncNotifier<void> {
//   @override
//   Future<void> build() async {}

//   Future<bool> saveMovie(MovieModel movie) async {
//     state =  AsyncLoading();
//     try {
//       await ref.read(downloadServiceProvider).saveMovie(movie);
//        await ref.read(downoldProvider.notifier).loadDownolds();
//       // state = AsyncData(null);
//       return true;
//     } catch (e, st) {
//       state = AsyncError(e, st);
//       return false;
//     }
//   }
// }

// final movieDetailsProvider = AsyncNotifierProvider<MovieDetailsViewModel, void>(
//   MovieDetailsViewModel.new,
// );
