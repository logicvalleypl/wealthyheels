class ConsultantModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  ConsultantModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory ConsultantModel.fromJson(Map<String, dynamic> json) => ConsultantModel(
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
  List<Consultant>? consultants;

  Data({
    this.total,
    this.totalPages,
    this.page,
    this.limit,
    this.consultants,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total: json["total"],
    totalPages: json["total_pages"],
    page: json["page"],
    limit: json["limit"],
    consultants: json["consultants"] == null
        ? []
        : List<Consultant>.from(json["consultants"]!.map((x) => Consultant.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "total_pages": totalPages,
    "page": page,
    "limit": limit,
    "consultants": consultants == null ? [] : List<dynamic>.from(consultants!.map((x) => x.toJson())),
  };
}

class Consultant {
  int? userId;
  int? userType;
  LastName? userTypeLabel;
  String? firstName;
  LastName? lastName;
  String? userName;
  String? uniqueId;
  String? email;
  int? phoneNo;
  String? phonePrefix;
  int? profileStatus;
  String? aboutMe;
  int? zipCode;
  int? timezoneId;
  Gender? gender;
  String? coachpic;
  int? createdBy;
  String? fcmToken;
  String? meetinglink;
  String? publicUrl;
  int? urlStatus;

  Consultant({
    this.userId,
    this.userType,
    this.userTypeLabel,
    this.firstName,
    this.lastName,
    this.userName,
    this.uniqueId,
    this.email,
    this.phoneNo,
    this.phonePrefix,
    this.profileStatus,
    this.aboutMe,
    this.zipCode,
    this.timezoneId,
    this.gender,
    this.coachpic,
    this.createdBy,
    this.fcmToken,
    this.meetinglink,
    this.publicUrl,
    this.urlStatus,
  });

  factory Consultant.fromJson(Map<String, dynamic> json) => Consultant(
    userId: json["user_id"],
    userType: json["user_type"],
    userTypeLabel: lastNameValues.map[json["user_type_label"]]!,
    firstName: json["first_name"],
    lastName: lastNameValues.map[json["last_name"]]!,
    userName: json["user_name"],
    uniqueId: json["unique_id"],
    email: json["email"],
    phoneNo: json["phone_no"],
    phonePrefix: json["phone_prefix"],
    profileStatus: json["profile_status"],
    aboutMe: json["about_me"],
    zipCode: json["zip_code"],
    timezoneId: json["timezone_id"],
    gender: genderValues.map[json["gender"]]!,
    coachpic: json["coachpic"],
    createdBy: json["created_by"],
    fcmToken: json["fcm_token"],
    meetinglink: json["meetinglink"],
    publicUrl: json["public_url"],
    urlStatus: json["url_status"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "user_type": userType,
    "user_type_label": lastNameValues.reverse[userTypeLabel],
    "first_name": firstName,
    "last_name": lastNameValues.reverse[lastName],
    "user_name": userName,
    "unique_id": uniqueId,
    "email": email,
    "phone_no": phoneNo,
    "phone_prefix": phonePrefix,
    "profile_status": profileStatus,
    "about_me": aboutMe,
    "zip_code": zipCode,
    "timezone_id": timezoneId,
    "gender": genderValues.reverse[gender],
    "coachpic": coachpic,
    "created_by": createdBy,
    "fcm_token": fcmToken,
    "meetinglink": meetinglink,
    "public_url": publicUrl,
    "url_status": urlStatus,
  };
}

enum Gender { MALE }

final genderValues = EnumValues({"Male": Gender.MALE});

enum LastName { COACH }

final lastNameValues = EnumValues({"Coach": LastName.COACH});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}