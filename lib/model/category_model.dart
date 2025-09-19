class ProductCategoryModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  ProductCategoryModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) => ProductCategoryModel(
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
  List<Category>? categories;

  Data({
    this.total,
    this.categories,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total: json["total"],
    categories: json["categories"] == null
        ? []
        : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
  };
}

class Category {
  int? id;
  String? name;

  Category({
    this.id,
    this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}