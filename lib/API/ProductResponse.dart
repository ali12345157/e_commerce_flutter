import 'dart:convert';

// Helper function to decode the JSON string
ProductResponse apiResponseFromJson(String str) => ProductResponse.fromJson(json.decode(str));

// Helper function to encode to a JSON string
String apiResponseToJson(ProductResponse data) => json.encode(data.toJson());

/// 1. The Top-Level Response Class
class ProductResponse {
  int? results;
  Metadata? metadata;
  List<Product>? data;

  ProductResponse({
    this.results,
    this.metadata,
    this.data,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) => ProductResponse(
    results: json["results"],
    metadata: json["metadata"] == null ? null : Metadata.fromJson(json["metadata"]),
    data: json["data"] == null ? null : List<Product>.from(json["data"]!.map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "results": results,
    "metadata": metadata?.toJson(),
    "data": data == null ? null : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Product {
  num? sold;
  List<String>? images;
  List<Subcategory>? subcategory;
  int? ratingsQuantity;
  String? id;
  String? title;
  String? slug;
  String? description;
  int? quantity;
  num? price;
  num? priceAfterDiscount;
  String? imageCover;
  Category? category;
  Brand? brand;
  num? ratingsAverage;
  String? createdAt;
  String? updatedAt;

  Product({
    this.sold,
    this.images,
    this.subcategory,
    this.ratingsQuantity,
    this.id,
    this.title,
    this.slug,
    this.description,
    this.quantity,
    this.price,
    this.priceAfterDiscount,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    sold: json["sold"],
    images: json["images"] == null ? null : List<String>.from(json["images"]!.map((x) => x)),
    subcategory: json["subcategory"] == null ? null : List<Subcategory>.from(json["subcategory"]!.map((x) => Subcategory.fromJson(x))),
    ratingsQuantity: json["ratingsQuantity"],
    // The JSON has both _id and id, we'll prefer `id`.
    id: json["id"] ?? json["_id"],
    title: json["title"],
    slug: json["slug"],
    description: json["description"],
    quantity: json["quantity"],
    price: json["price"],
    priceAfterDiscount: json["priceAfterDiscount"],
    imageCover: json["imageCover"],
    category: json["category"] == null ? null : Category.fromJson(json["category"]),
    brand: json["brand"] == null ? null : Brand.fromJson(json["brand"]),
    ratingsAverage: json["ratingsAverage"],
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
  );

  Map<String, dynamic> toJson() => {
    "sold": sold,
    "images": images == null ? null : List<dynamic>.from(images!.map((x) => x)),
    "subcategory": subcategory == null ? null : List<dynamic>.from(subcategory!.map((x) => x.toJson())),
    "ratingsQuantity": ratingsQuantity,
    "id": id,
    "title": title,
    "slug": slug,
    "description": description,
    "quantity": quantity,
    "price": price,
    "priceAfterDiscount": priceAfterDiscount,
    "imageCover": imageCover,
    "category": category?.toJson(),
    "brand": brand?.toJson(),
    "ratingsAverage": ratingsAverage,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };
}



class Brand {
  String? id;
  String? name;
  String? slug;
  String? image;

  Brand({
    this.id,
    this.name,
    this.slug,
    this.image,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json["_id"],
    name: json["name"],
    slug: json["slug"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "slug": slug,
    "image": image,
  };
}

class Category {
  String? id;
  String? name;
  String? slug;
  String? image;

  Category({
    this.id,
    this.name,
    this.slug,
    this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["_id"],
    name: json["name"],
    slug: json["slug"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "slug": slug,
    "image": image,
  };
}

class Subcategory {
  String? id;
  String? name;
  String? slug;
  String? category;

  Subcategory({
    this.id,
    this.name,
    this.slug,
    this.category,
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
    id: json["_id"],
    name: json["name"],
    slug: json["slug"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "slug": slug,
    "category": category,
  };
}

class Metadata {
  int? currentPage;
  int? numberOfPages;
  int? limit;
  int? nextPage;

  Metadata({
    this.currentPage,
    this.numberOfPages,
    this.limit,
    this.nextPage,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
    currentPage: json["currentPage"],
    numberOfPages: json["numberOfPages"],
    limit: json["limit"],
    nextPage: json["nextPage"],
  );

  Map<String, dynamic> toJson() => {
    "currentPage": currentPage,
    "numberOfPages": numberOfPages,
    "limit": limit,
    "nextPage": nextPage,
  };
}