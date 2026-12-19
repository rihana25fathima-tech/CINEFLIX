import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/image_constants.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/details/views/movi_details_screen.dart';
import 'package:flutter/material.dart';

class FeaturedMovieBanner extends StatefulWidget {
  final List<MovieModel> movies;

  const FeaturedMovieBanner({super.key, required this.movies});

  @override
  State<FeaturedMovieBanner> createState() => _FeaturedMovieBannerState();
}

class _FeaturedMovieBannerState extends State<FeaturedMovieBanner> {
  late PageController pageController;
  Timer? timer;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    pageController = PageController(viewportFraction: 0.98);

    timer = Timer.periodic(Duration(seconds: 4), (timer) {
      if (widget.movies.length < 3) return;

      currentIndex++;

      if (currentIndex >= widget.movies.length) {
        currentIndex = 0;
      }

      if (pageController.hasClients) {
        pageController.animateToPage(
          currentIndex,
          duration: Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.movies.isEmpty
        ? SizedBox()
        : SizedBox(
            height: 300,
            width: double.infinity,
            child: PageView.builder(
              controller: pageController,
              itemCount: widget.movies.length,
              padEnds: false,
              pageSnapping: true,
              physics: PageScrollPhysics(),
              onPageChanged: (index) {
                currentIndex = index;
              },
              itemBuilder: (context, index) {
                final movie = widget.movies[index];
                final imagePath = movie.backdropPath ?? movie.posterPath;
                final imageUrl = imagePath != null
                    ? '${ImageConstants.backdropUrl}$imagePath'
                    : null;

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background Image
                    if (imageUrl != null)
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) {
                          return Container(color: Color(0xFF252525));
                        },
                        errorWidget: (context, url, error) {
                          return Container(
                            color: Color(0xFF252525),
                            child: Icon(
                              Icons.movie,
                              color: Colors.white54,
                              size: 40,
                            ),
                          );
                        },
                      )
                    else
                      Container(color: Color(0xFF252525)),
                    // Bottom Gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.4),
                            Colors.black.withValues(alpha: 0.95),
                          ],
                          stops: [0.2, 0.55, 1.0],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 18,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Movie Title
                          Text(
                            movie.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 17),
                              SizedBox(width: 5),
                              Text(
                                movie.voteAverage.toStringAsFixed(1),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 12),
                              Text(
                                movie.releaseDate.isNotEmpty
                                    ? movie.releaseDate.substring(0, 4)
                                    : 'N/A',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Text(
                            movie.overview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {},
                                  icon: Icon(Icons.play_arrow, size: 22),
                                  label: Text('Play'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    elevation: 0,
                                    padding: EdgeInsets.symmetric(vertical: 11),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MovieDetailsScreen(movie: movie),
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.info_outline, size: 19),
                                  label: Text('More Info'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white24,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: EdgeInsets.symmetric(vertical: 11),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          );
  }
}
