

class HomeModel {
  num? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  HomeModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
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
  List<Book>? books;
  List<Book>? courses;
  List<Community>? communities;
  List<News>? news;

  Data({
    this.books,
    this.courses,
    this.communities,
    this.news,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    books: json["books"] == null
        ? []
        : List<Book>.from(json["books"].map((x) => Book.fromJson(x))),
    courses: json["courses"] == null
        ? []
        : List<Book>.from(json["courses"].map((x) => Book.fromJson(x))),
    communities: json["communities"] == null
        ? []
        : List<Community>.from(
        json["communities"].map((x) => Community.fromJson(x))),
    news: json["news"] == null
        ? []
        : List<News>.from(json["news"].map((x) => News.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "books": books == null
        ? []
        : List<dynamic>.from(books!.map((x) => x.toJson())),
    "courses": courses == null
        ? []
        : List<dynamic>.from(courses!.map((x) => x.toJson())),
    "communities": communities == null
        ? []
        : List<dynamic>.from(communities!.map((x) => x.toJson())),
    "news": news == null
        ? []
        : List<dynamic>.from(news!.map((x) => x.toJson())),
  };
}

class Book {
  num? id;
  String? title;
  String? author;
  String? description;
  String? image;
  num? charges;
  String? link;
  String? trainer;

  Book({
    this.id,
    this.title,
    this.author,
    this.description,
    this.image,
    this.charges,
    this.link,
    this.trainer,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json["id"],
    title: json["title"],
    author: json["author"],
    description: json["description"],
    image: json["image"],
    charges: json["charges"],
    link: json["link"],
    trainer: json["trainer"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "author": author,
    "description": description,
    "image": image,
    "charges": charges,
    "link": link,
    "trainer": trainer,
  };
}

class Community {
  num? id;
  String? title;
  String? description;
  String? image;

  Community({
    this.id,
    this.title,
    this.description,
    this.image,
  });

  factory Community.fromJson(Map<String, dynamic> json) => Community(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "image": image,
  };
}

class News {
  num? id;
  String? title;
  String? description;
  String? image;
  num? categoryId;
  String? categoryName;

  News({
    this.id,
    this.title,
    this.description,
    this.image,
    this.categoryId,
    this.categoryName,
  });

  factory News.fromJson(Map<String, dynamic> json) => News(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    image: json["image"],
    categoryId: json["category_id"],
    categoryName: json["category_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "image": image,
    "category_id": categoryId,
    "category_name": categoryName,
  };
}

