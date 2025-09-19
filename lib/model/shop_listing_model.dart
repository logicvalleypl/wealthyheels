class ShopListingModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  ShopListingModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory ShopListingModel.fromJson(Map<String, dynamic> json) => ShopListingModel(
    responseCode: json["responseCode"],
    responseState: json["responseState"],
    responseText: json["responseText"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "responseState": responseState,
    "responseText": responseText,
    "data": data?.toJson(),
  };
}

class Data {
  int? total;
  int? totalPages;
  int? page;
  int? limit;
  List<Shop>? shops;

  Data({
    this.total,
    this.totalPages,
    this.page,
    this.limit,
    this.shops,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total: json["total"],
    totalPages: json["total_pages"],
    page: json["page"],
    limit: json["limit"],
    shops: json["shops"] == null ? [] : List<Shop>.from(json["shops"]!.map((x) => Shop.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "total_pages": totalPages,
    "page": page,
    "limit": limit,
    "shops": shops == null ? [] : List<dynamic>.from(shops!.map((x) => x.toJson())),
  };
}

class Shop {
  int? id;
  String? title;
  String? author;
  String? description;
  String? image;
  int? charges;
  String? link;
  String? categoryName; // Changed to String to match API
  String? createdBy; // Changed to String to match API
  dynamic updatedBy;

  Shop({
    this.id,
    this.title,
    this.author,
    this.description,
    this.image,
    this.charges,
    this.link,
    this.categoryName,
    this.createdBy,
    this.updatedBy,
  });

  // factory Shop.fromJson(Map<String, dynamic> json) => Shop(
  //   id: json["id"],
  //   title: json["title"],
  //   author: json["author"],
  //   description: json["description"],
  //   image: json["image"],
  //   charges: json["charges"],
  //   link: json["link"],
  //   categoryName: json["category_name"],
  //   createdBy: json["created_by"],
  //   updatedBy: json["updated_by"],
  // );

  factory Shop.fromJson(Map<String, dynamic> json) => Shop(
    id: json["id"] != null ? (json["id"] as num).toInt() : null,
    title: json["title"],
    author: json["author"],
    description: json["description"],
    image: json["image"],
    charges: json["charges"] != null ? (json["charges"] as num).toInt() : null,
    link: json["link"],
    categoryName: json["category_name"],
    createdBy: json["created_by"],
    updatedBy: json["updated_by"],
    );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "author": author,
    "description": description,
    "image": image,
    "charges": charges,
    "link": link,
    "category_name": categoryName,
    "created_by": createdBy,
    "updated_by": updatedBy,
  };
}