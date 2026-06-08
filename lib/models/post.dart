class Post {
  int? _page;
  List<Results>? _results;
  int? _totalPages;
  int? _totalResults;

  Post(
      {int? page, List<Results>? results, int? totalPages, int? totalResults}) {
    if (page != null) {
      this._page = page;
    }
    if (results != null) {
      this._results = results;
    }
    if (totalPages != null) {
      this._totalPages = totalPages;
    }
    if (totalResults != null) {
      this._totalResults = totalResults;
    }
  }

  int? get page => _page;
  set page(int? page) => _page = page;
  List<Results>? get results => _results;
  set results(List<Results>? results) => _results = results;
  int? get totalPages => _totalPages;
  set totalPages(int? totalPages) => _totalPages = totalPages;
  int? get totalResults => _totalResults;
  set totalResults(int? totalResults) => _totalResults = totalResults;

  Post.fromJson(Map<String, dynamic> json) {
    _page = json['page'];
    if (json['results'] != null) {
      _results = <Results>[];
      json['results'].forEach((v) {
        _results!.add(new Results.fromJson(v));
      });
    }
    _totalPages = json['total_pages'];
    _totalResults = json['total_results'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this._page;
    if (this._results != null) {
      data['results'] = this._results!.map((v) => v.toJson()).toList();
    }
    data['total_pages'] = this._totalPages;
    data['total_results'] = this._totalResults;
    return data;
  }
}

class Results {
  bool? _adult;
  int? _gender;
  int? _id;
  String? _knownForDepartment;
  String? _name;
  String? _originalName;
  double? _popularity;
  String? _profilePath;
  List<KnownFor>? _knownFor;

  Results(
      {bool? adult,
      int? gender,
      int? id,
      String? knownForDepartment,
      String? name,
      String? originalName,
      double? popularity,
      String? profilePath,
      List<KnownFor>? knownFor}) {
    if (adult != null) {
      this._adult = adult;
    }
    if (gender != null) {
      this._gender = gender;
    }
    if (id != null) {
      this._id = id;
    }
    if (knownForDepartment != null) {
      this._knownForDepartment = knownForDepartment;
    }
    if (name != null) {
      this._name = name;
    }
    if (originalName != null) {
      this._originalName = originalName;
    }
    if (popularity != null) {
      this._popularity = popularity;
    }
    if (profilePath != null) {
      this._profilePath = profilePath;
    }
    if (knownFor != null) {
      this._knownFor = knownFor;
    }
  }

  bool? get adult => _adult;
  set adult(bool? adult) => _adult = adult;
  int? get gender => _gender;
  set gender(int? gender) => _gender = gender;
  int? get id => _id;
  set id(int? id) => _id = id;
  String? get knownForDepartment => _knownForDepartment;
  set knownForDepartment(String? knownForDepartment) =>
      _knownForDepartment = knownForDepartment;
  String? get name => _name;
  set name(String? name) => _name = name;
  String? get originalName => _originalName;
  set originalName(String? originalName) => _originalName = originalName;
  double? get popularity => _popularity;
  set popularity(double? popularity) => _popularity = popularity;
  String? get profilePath => _profilePath;
  set profilePath(String? profilePath) => _profilePath = profilePath;
  List<KnownFor>? get knownFor => _knownFor;
  set knownFor(List<KnownFor>? knownFor) => _knownFor = knownFor;

  Results.fromJson(Map<String, dynamic> json) {
    _adult = json['adult'];
    _gender = json['gender'];
    _id = json['id'];
    _knownForDepartment = json['known_for_department'];
    _name = json['name'];
    _originalName = json['original_name'];
    _popularity = json['popularity'];
    _profilePath = json['profile_path'];
    if (json['known_for'] != null) {
      _knownFor = <KnownFor>[];
      json['known_for'].forEach((v) {
        _knownFor!.add(new KnownFor.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['adult'] = this._adult;
    data['gender'] = this._gender;
    data['id'] = this._id;
    data['known_for_department'] = this._knownForDepartment;
    data['name'] = this._name;
    data['original_name'] = this._originalName;
    data['popularity'] = this._popularity;
    data['profile_path'] = this._profilePath;
    if (this._knownFor != null) {
      data['known_for'] = this._knownFor!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class KnownFor {
  bool? _adult;
  String? _backdropPath;
  int? _id;
  String? _name;
  String? _originalName;
  String? _overview;
  String? _posterPath;
  String? _mediaType;
  String? _originalLanguage;
  List<int>? _genreIds;
  double? _popularity;
  String? _firstAirDate;
  bool? _softcore;
  double? _voteAverage;
  int? _voteCount;
  List<String>? _originCountry;
  String? _title;
  String? _originalTitle;
  String? _releaseDate;
  bool? _video;

  KnownFor(
      {bool? adult,
      String? backdropPath,
      int? id,
      String? name,
      String? originalName,
      String? overview,
      String? posterPath,
      String? mediaType,
      String? originalLanguage,
      List<int>? genreIds,
      double? popularity,
      String? firstAirDate,
      bool? softcore,
      double? voteAverage,
      int? voteCount,
      List<String>? originCountry,
      String? title,
      String? originalTitle,
      String? releaseDate,
      bool? video}) {
    if (adult != null) {
      this._adult = adult;
    }
    if (backdropPath != null) {
      this._backdropPath = backdropPath;
    }
    if (id != null) {
      this._id = id;
    }
    if (name != null) {
      this._name = name;
    }
    if (originalName != null) {
      this._originalName = originalName;
    }
    if (overview != null) {
      this._overview = overview;
    }
    if (posterPath != null) {
      this._posterPath = posterPath;
    }
    if (mediaType != null) {
      this._mediaType = mediaType;
    }
    if (originalLanguage != null) {
      this._originalLanguage = originalLanguage;
    }
    if (genreIds != null) {
      this._genreIds = genreIds;
    }
    if (popularity != null) {
      this._popularity = popularity;
    }
    if (firstAirDate != null) {
      this._firstAirDate = firstAirDate;
    }
    if (softcore != null) {
      this._softcore = softcore;
    }
    if (voteAverage != null) {
      this._voteAverage = voteAverage;
    }
    if (voteCount != null) {
      this._voteCount = voteCount;
    }
    if (originCountry != null) {
      this._originCountry = originCountry;
    }
    if (title != null) {
      this._title = title;
    }
    if (originalTitle != null) {
      this._originalTitle = originalTitle;
    }
    if (releaseDate != null) {
      this._releaseDate = releaseDate;
    }
    if (video != null) {
      this._video = video;
    }
  }

  bool? get adult => _adult;
  set adult(bool? adult) => _adult = adult;
  String? get backdropPath => _backdropPath;
  set backdropPath(String? backdropPath) => _backdropPath = backdropPath;
  int? get id => _id;
  set id(int? id) => _id = id;
  String? get name => _name;
  set name(String? name) => _name = name;
  String? get originalName => _originalName;
  set originalName(String? originalName) => _originalName = originalName;
  String? get overview => _overview;
  set overview(String? overview) => _overview = overview;
  String? get posterPath => _posterPath;
  set posterPath(String? posterPath) => _posterPath = posterPath;
  String? get mediaType => _mediaType;
  set mediaType(String? mediaType) => _mediaType = mediaType;
  String? get originalLanguage => _originalLanguage;
  set originalLanguage(String? originalLanguage) =>
      _originalLanguage = originalLanguage;
  List<int>? get genreIds => _genreIds;
  set genreIds(List<int>? genreIds) => _genreIds = genreIds;
  double? get popularity => _popularity;
  set popularity(double? popularity) => _popularity = popularity;
  String? get firstAirDate => _firstAirDate;
  set firstAirDate(String? firstAirDate) => _firstAirDate = firstAirDate;
  bool? get softcore => _softcore;
  set softcore(bool? softcore) => _softcore = softcore;
  double? get voteAverage => _voteAverage;
  set voteAverage(double? voteAverage) => _voteAverage = voteAverage;
  int? get voteCount => _voteCount;
  set voteCount(int? voteCount) => _voteCount = voteCount;
  List<String>? get originCountry => _originCountry;
  set originCountry(List<String>? originCountry) =>
      _originCountry = originCountry;
  String? get title => _title;
  set title(String? title) => _title = title;
  String? get originalTitle => _originalTitle;
  set originalTitle(String? originalTitle) => _originalTitle = originalTitle;
  String? get releaseDate => _releaseDate;
  set releaseDate(String? releaseDate) => _releaseDate = releaseDate;
  bool? get video => _video;
  set video(bool? video) => _video = video;

  KnownFor.fromJson(Map<String, dynamic> json) {
    _adult = json['adult'];
    _backdropPath = json['backdrop_path'];
    _id = json['id'];
    _name = json['name'];
    _originalName = json['original_name'];
    _overview = json['overview'];
    _posterPath = json['poster_path'];
    _mediaType = json['media_type'];
    _originalLanguage = json['original_language'];
    _genreIds = json['genre_ids'].cast<int>();
    _popularity = json['popularity'];
    _firstAirDate = json['first_air_date'];
    _softcore = json['softcore'];
    _voteAverage = json['vote_average'];
    _voteCount = json['vote_count'];
    _originCountry = json['origin_country'].cast<String>();
    _title = json['title'];
    _originalTitle = json['original_title'];
    _releaseDate = json['release_date'];
    _video = json['video'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['adult'] = this._adult;
    data['backdrop_path'] = this._backdropPath;
    data['id'] = this._id;
    data['name'] = this._name;
    data['original_name'] = this._originalName;
    data['overview'] = this._overview;
    data['poster_path'] = this._posterPath;
    data['media_type'] = this._mediaType;
    data['original_language'] = this._originalLanguage;
    data['genre_ids'] = this._genreIds;
    data['popularity'] = this._popularity;
    data['first_air_date'] = this._firstAirDate;
    data['softcore'] = this._softcore;
    data['vote_average'] = this._voteAverage;
    data['vote_count'] = this._voteCount;
    data['origin_country'] = this._originCountry;
    data['title'] = this._title;
    data['original_title'] = this._originalTitle;
    data['release_date'] = this._releaseDate;
    data['video'] = this._video;
    return data;
  }
}
