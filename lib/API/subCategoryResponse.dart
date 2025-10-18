/// results : 60
/// metadata : {"currentPage":1,"numberOfPages":2,"limit":40,"nextPage":2}
/// data : [{"_id":"6407f40db575d3b90bf957fa","name":"Computer Accessories","slug":"computer-accessories","category":"6439d2d167d9aa4ca970649f","createdAt":"2023-03-08T02:33:49.497Z","updatedAt":"2023-04-14T23:00:38.611Z"}]

class SubCategoryResponse {
  SubCategoryResponse({
    num? results,
    Metadata? metadata,
    List<SubCategoryData>? data,
  }) {
    _results = results;
    _metadata = metadata;
    _data = data;
  }

  SubCategoryResponse.fromJson(dynamic json) {
    _results = json['results'];
    _metadata =
    json['metadata'] != null ? Metadata.fromJson(json['metadata']) : null;
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data!.add(SubCategoryData.fromJson(v));
      });
    }
  }

  num? _results;
  Metadata? _metadata;
  List<SubCategoryData>? _data;

  SubCategoryResponse copyWith({
    num? results,
    Metadata? metadata,
    List<SubCategoryData>? data,
  }) =>
      SubCategoryResponse(
        results: results ?? _results,
        metadata: metadata ?? _metadata,
        data: data ?? _data,
      );

  num? get results => _results;
  Metadata? get metadata => _metadata;
  List<SubCategoryData>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['results'] = _results;
    if (_metadata != null) {
      map['metadata'] = _metadata!.toJson();
    }
    if (_data != null) {
      map['data'] = _data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// _id : "6407f40db575d3b90bf957fa"
/// name : "Computer Accessories"
/// slug : "computer-accessories"
/// category : "6439d2d167d9aa4ca970649f"
/// createdAt : "2023-03-08T02:33:49.497Z"
/// updatedAt : "2023-04-14T23:00:38.611Z"

class SubCategoryData {
  SubCategoryData({
    String? id,
    String? name,
    String? slug,
    String? category,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _name = name;
    _slug = slug;
    _category = category;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  SubCategoryData.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _slug = json['slug'];
    _category = json['category'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }

  String? _id;
  String? _name;
  String? _slug;
  String? _category;
  String? _createdAt;
  String? _updatedAt;

  SubCategoryData copyWith({
    String? id,
    String? name,
    String? slug,
    String? category,
    String? createdAt,
    String? updatedAt,
  }) =>
      SubCategoryData(
        id: id ?? _id,
        name: name ?? _name,
        slug: slug ?? _slug,
        category: category ?? _category,
        createdAt: createdAt ?? _createdAt,
        updatedAt: updatedAt ?? _updatedAt,
      );

  String? get id => _id;
  String? get name => _name;
  String? get slug => _slug;
  String? get category => _category;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['slug'] = _slug;
    map['category'] = _category;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }
}

/// currentPage : 1
/// numberOfPages : 2
/// limit : 40
/// nextPage : 2

class Metadata {
  Metadata({
    num? currentPage,
    num? numberOfPages,
    num? limit,
    num? nextPage,
  }) {
    _currentPage = currentPage;
    _numberOfPages = numberOfPages;
    _limit = limit;
    _nextPage = nextPage;
  }

  Metadata.fromJson(dynamic json) {
    _currentPage = json['currentPage'];
    _numberOfPages = json['numberOfPages'];
    _limit = json['limit'];
    _nextPage = json['nextPage'];
  }

  num? _currentPage;
  num? _numberOfPages;
  num? _limit;
  num? _nextPage;

  Metadata copyWith({
    num? currentPage,
    num? numberOfPages,
    num? limit,
    num? nextPage,
  }) =>
      Metadata(
        currentPage: currentPage ?? _currentPage,
        numberOfPages: numberOfPages ?? _numberOfPages,
        limit: limit ?? _limit,
        nextPage: nextPage ?? _nextPage,
      );

  num? get currentPage => _currentPage;
  num? get numberOfPages => _numberOfPages;
  num? get limit => _limit;
  num? get nextPage => _nextPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['currentPage'] = _currentPage;
    map['numberOfPages'] = _numberOfPages;
    map['limit'] = _limit;
    map['nextPage'] = _nextPage;
    return map;
  }
}
