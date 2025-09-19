

class LoginModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  LoginModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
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
  int? userId;
  int? userType;
  String? userTypeLabel;
  String? firstName;
  String? lastName;
  String? userName;
  String? uniqueId;
  String? email;
  String? phoneNo;
  String? phonePrefix;
  int? profileStatus;
  String? aboutMe;
  dynamic zipCode;
  dynamic timezoneId;
  String? gender;
  String? coachpic;
  String? createdBy;
  String? fcmToken;
  String? categoryName;
  String? state;
  String? country;
  String? locationCode;
  DateTime? dob;
  DateTime? club;
  String? token;

  Data({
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
    this.categoryName,
    this.state,
    this.country,
    this.locationCode,
    this.dob,
    this.club,
    this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    userId: json["user_id"],
    userType: json["user_type"],
    userTypeLabel: json["user_type_label"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    userName: json["user_name"],
    uniqueId: json["unique_id"],
    email: json["email"],
    phoneNo: json["phone_no"],
    phonePrefix: json["phone_prefix"],
    profileStatus: json["profile_status"],
    aboutMe: json["about_me"],
    zipCode: json["zip_code"],
    timezoneId: json["timezone_id"],
    gender: json["gender"],
    coachpic: json["coachpic"],
    createdBy: json["created_by"],
    fcmToken: json["fcm_token"],
    categoryName: json["category_name"],
    state: json["state"],
    country: json["country"],
    locationCode: json["location_code"],
    dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
    club: json["club"] == null ? null : DateTime.parse(json["club"]),
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "user_type": userType,
    "user_type_label": userTypeLabel,
    "first_name": firstName,
    "last_name": lastName,
    "user_name": userName,
    "unique_id": uniqueId,
    "email": email,
    "phone_no": phoneNo,
    "phone_prefix": phonePrefix,
    "profile_status": profileStatus,
    "about_me": aboutMe,
    "zip_code": zipCode,
    "timezone_id": timezoneId,
    "gender": gender,
    "coachpic": coachpic,
    "created_by": createdBy,
    "fcm_token": fcmToken,
    "category_name": categoryName,
    "state": state,
    "country": country,
    "location_code": locationCode,
    "dob": "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
    "club": "${club!.year.toString().padLeft(4, '0')}-${club!.month.toString().padLeft(2, '0')}-${club!.day.toString().padLeft(2, '0')}",
    "token": token,
  };
}
