// about_model.dart
class AboutModel {
  final Data? data;

  AboutModel({this.data});

  factory AboutModel.fromJson(Map<String, dynamic> json) {
    return AboutModel(
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }
}

class Data {
  final List<StaticPage>? staticPages;

  Data({this.staticPages});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      staticPages: (json['static_pages'] as List<dynamic>?)
          ?.map((e) => StaticPage.fromJson(e))
          .toList(),
    );
  }
}

class StaticPage {
  final int? id;
  final String? title;
  final String? slug;
  final String? content;
  final String? image;
  final String? createdAt;
  final String? updatedAt;

  StaticPage({
    this.id,
    this.title,
    this.slug,
    this.content,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  factory StaticPage.fromJson(Map<String, dynamic> json) {
    return StaticPage(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      content: json['content'],
      image: json['image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
