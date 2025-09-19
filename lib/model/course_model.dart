class CourseListingModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  CourseListingModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory CourseListingModel.fromJson(Map<String, dynamic> json) => CourseListingModel(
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
  List<Course>? courses;

  Data({
    this.total,
    this.totalPages,
    this.page,
    this.limit,
    this.courses,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total: json["total"],
    totalPages: json["total_pages"],
    page: json["page"],
    limit: json["limit"],
    courses: json["courses"] == null
        ? []
        : List<Course>.from(json["courses"]!.map((x) => Course.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "total_pages": totalPages,
    "page": page,
    "limit": limit,
    "courses": courses == null ? [] : List<dynamic>.from(courses!.map((x) => x.toJson())),
  };
}

class Course {
  int? id;
  String? title;
  String? trainer;
  String? description;
  String? image;
  String? location;
  int? charges;
  String? link;
  int? categoryId;

  Course({
    this.id,
    this.title,
    this.trainer,
    this.description,
    this.image,
    this.charges,
    this.link,
    this.categoryId,
    this.location
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
    id: json["id"],
    title: json["title"],
    trainer: json["trainer"],
    description: json["description"],
    image: json["image"],
    location: json["location_code"],
    charges: json["charges"],
    link: json["link"],
    categoryId: json["category_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "trainer": trainer,
    "description": description,
    "image": image,
    "location": location,
    "charges": charges,
    "link": link,
    "category_id": categoryId,
  };
}