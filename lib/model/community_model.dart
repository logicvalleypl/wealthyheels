// class CommunityModel {
//   int? responseCode;
//   String? responseState;
//   String? responseText;
//   Data? data;

//   CommunityModel({
//     this.responseCode,
//     this.responseState,
//     this.responseText,
//     this.data,
//   });

//   factory CommunityModel.fromJson(Map<String, dynamic> json) => CommunityModel(
//     responseCode: json["responseCode"],
//     responseState: json["responseState"],
//     responseText: json["responseText"],
//     data: json["data"] == null ? null : Data.fromJson(json["data"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "responseCode": responseCode,
//     "responseState": responseState,
//     "responseText": responseText,
//     "data": data?.toJson(),
//   };
// }

// class Data {
//   int? total;
//   int? totalPages;
//   int? page;
//   int? limit;
//   List<Community>? communities;

//   Data({
//     this.total,
//     this.totalPages,
//     this.page,
//     this.limit,
//     this.communities,
//   });

//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     total: json["total"],
//     totalPages: json["total_pages"],
//     page: json["page"],
//     limit: json["limit"],
//     communities: json["communities"] == null
//         ? []
//         : List<Community>.from(json["communities"]!.map((x) => Community.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "total": total,
//     "total_pages": totalPages,
//     "page": page,
//     "limit": limit,
//     "communities": communities == null ? [] : List<dynamic>.from(communities!.map((x) => x.toJson())),
//   };
// }

// class Community {
//   int? id;
//   String? title;
//   String? description;
//   String? author;
//   String? image;
//   String? adminName;
//   String? categoryName;
//   String? createdBy;
//   dynamic updatedBy;
//   int? membersCount;

//   Community({
//     this.id,
//     this.title,
//     this.description,
//     this.author,
//     this.image,
//     this.adminName,
//     this.categoryName,
//     this.createdBy,
//     this.updatedBy,
//     this.membersCount,
//   });

//   factory Community.fromJson(Map<String, dynamic> json) => Community(
//     id: json["id"],
//     title: json["title"]?.toString(),
//     description: json["description"]?.toString(),
//     author: json["author"]?.toString(),
//     image: json["image"],
//     adminName: json["admin_name"],
//     categoryName: json["category_name"],
//     createdBy: json["created_by"]?.toString(),
//     updatedBy: json["updated_by"],
//     membersCount: json["members_count"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "description": description,
//     "author": author,
//     "image": image,
//     "admin_name": adminName,
//     "category_name": categoryName,
//     "created_by": createdBy,
//     "updated_by": updatedBy,
//     "members_count": membersCount,
//   };
// }

import 'package:flutter/material.dart';

class CommunityModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  CommunityModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory CommunityModel.fromJson(Map<String, dynamic> json) => CommunityModel(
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
  List<Community>? communities;

  Data({this.total, this.totalPages, this.page, this.limit, this.communities});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total: json["total"],
    totalPages: json["total_pages"],
    page: json["page"],
    limit: json["limit"],
    communities:
        json["communities"] == null
            ? []
            : List<Community>.from(
              json["communities"]!.map((x) => Community.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "total_pages": totalPages,
    "page": page,
    "limit": limit,
    "communities":
        communities == null
            ? []
            : List<dynamic>.from(communities!.map((x) => x.toJson())),
  };
}

class Community {
  int? id;
  String? title;
  String? description;
  String? author;
  String? image;
  String? adminName;
  String? categoryName;
  String? createdBy;
  dynamic updatedBy;
  int? membersCount;
  double? charges; // Added charges field

  Community({
    this.id,
    this.title,
    this.description,
    this.author,
    this.image,
    this.adminName,
    this.categoryName,
    this.createdBy,
    this.updatedBy,
    this.membersCount,
    this.charges,
  });

  factory Community.fromJson(Map<String, dynamic> json) => Community(
    id: json["id"],
    title: json["title"]?.toString(),
    description: json["description"]?.toString(),
    author: json["author"]?.toString(),
    image: json["image"],
    adminName: json["admin_name"],
    categoryName: json["category_name"],
    createdBy: json["created_by"]?.toString(),
    updatedBy: json["updated_by"],
    membersCount: json["members_count"],
    charges: (json["charges"] ?? 0).toDouble(), // Parse charges safely
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "author": author,
    "image": image,
    "admin_name": adminName,
    "category_name": categoryName,
    "created_by": createdBy,
    "updated_by": updatedBy,
    "members_count": membersCount,
    "charges": charges,
  };
}
