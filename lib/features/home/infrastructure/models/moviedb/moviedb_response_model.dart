import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/movie_moviedb_model.dart';

class MoviedbResponseModel {
  final Dates? dates;
  final int page;
  final List<MovieMoviedbModel> results;
  final int totalPages;
  final int totalResults;

  MoviedbResponseModel({
    this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MoviedbResponseModel.fromJson(Map<String, dynamic> json) => MoviedbResponseModel(
        dates: json["dates"] == null ? null : Dates.fromJson(json["dates"]),
        page: json["page"],
        results: json["results"] == null ? [] : List<MovieMoviedbModel>.from(json["results"].map((x) => MovieMoviedbModel.fromJson(x))),
        totalPages: json["total_pages"],
        totalResults: json["total_results"],
      );

  Map<String, dynamic> toJson() => {
        "dates": dates?.toJson(),
        "page": page,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "total_pages": totalPages,
        "total_results": totalResults,
      };
}

class Dates {
  Dates({
    required this.maximum,
    required this.minimum,
  });

  String maximum;
  String minimum;

  factory Dates.fromJson(Map<String, dynamic> json) => Dates(
        maximum: json["maximum"],
        minimum: json["minimum"],
      );

  Map<String, dynamic> toJson() => {
        "maximum": maximum,
        "minimum": minimum,
      };
}
