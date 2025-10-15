class CategoryResponse {
  final int? responseCode;
  final String? responseState;
  final String? responseText;
  final CategoryData? data;

  CategoryResponse({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      responseCode: json['responseCode'] as int?,
      responseState: json['responseState'] as String?,
      responseText: json['responseText'] as String?,
      data: json['data'] != null ? CategoryData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'responseCode': responseCode,
      'responseState': responseState,
      'responseText': responseText,
      'data': data?.toJson(),
    };
  }
}

class CategoryData {
  final int? total;
  final List<Category>? categories;

  CategoryData({this.total, this.categories});

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      total: json['total'] as int?,
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map((item) => Category.fromJson(item))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'categories': categories?.map((c) => c.toJson()).toList(),
    };
  }
}

class Category {
  final int? id;
  final String? name;

  Category({this.id, this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(id: json['id'] as int?, name: json['name'] as String?);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
