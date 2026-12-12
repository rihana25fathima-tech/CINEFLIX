import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
    static const String baseUrl ="https://api.themoviedb.org/3";
static const String imageUrl =      "https://image.tmdb.org/t/p/w500";
static String get accessToken => dotenv.env["TMDB_ACCESS_TOKEN"] ?? "";
}