class ProfileModel {
  int? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  ProfileModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    responseCode: json["responseCode"] is String
        ? int.tryParse(json["responseCode"])
        : json["responseCode"],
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
  PersonalProfile? personalProfile;
  ProfessionalProfile? professionalProfile;

  Data({
    this.personalProfile,
    this.professionalProfile,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    personalProfile: json["personal_profile"] == null
        ? null
        : PersonalProfile.fromJson(json["personal_profile"]),
    professionalProfile: json["professional_profile"] == null
        ? null
        : ProfessionalProfile.fromJson(json["professional_profile"]),
  );

  Map<String, dynamic> toJson() => {
    "personal_profile": personalProfile?.toJson(),
    "professional_profile": professionalProfile?.toJson(),
  };
}

class PersonalProfile {
  int? userId;
  int? userType;
  String? userTypeLabel;
  String? firstName;
  String? lastName;
  String? userName;
  String? uniqueId;
  String? email;
  dynamic phoneNo;
  dynamic phonePrefix;
  int? profileStatus;
  String? aboutMe;
  String? zipCode; // Changed to String? to match JSON
  String? timezoneId; // Changed to String? to match JSON
  String? gender;
  String? coachpic;
  String? createdBy;
  String? fcmToken;
  String? categoryName; // Added missing field
  String? state; // Added missing field
  String? country; // Added missing field
  String? locationCode; // Added missing field
  DateTime? dob;
  DateTime? club;
  int? emailVerified;
  int? phoneNoVerified;

  PersonalProfile({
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
    this.emailVerified,
    this.phoneNoVerified,
  });

  factory PersonalProfile.fromJson(Map<String, dynamic> json) => PersonalProfile(
    userId: json["user_id"] is String
        ? int.tryParse(json["user_id"])
        : json["user_id"],
    userType: json["user_type"] is String
        ? int.tryParse(json["user_type"])
        : json["user_type"],
    userTypeLabel: json["user_type_label"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    userName: json["user_name"],
    uniqueId: json["unique_id"],
    email: json["email"],
    phoneNo: json["phone_no"],
    phonePrefix: json["phone_prefix"],
    profileStatus: json["profile_status"] is String
        ? int.tryParse(json["profile_status"])
        : json["profile_status"],
    aboutMe: json["about_me"],
    zipCode: json["zip_code"]?.toString(), // Handle as string
    timezoneId: json["timezone_id"]?.toString(), // Handle as string
    gender: json["gender"],
    coachpic: json["coachpic"],
    createdBy: json["created_by"],
    fcmToken: json["fcm_token"],
    categoryName: json["category_name"],
    state: json["state"],
    country: json["country"],
    locationCode: json["location_code"],
    dob: json["dob"] == null ? null : DateTime.tryParse(json["dob"]),
    club: json["club"] == null ? null : DateTime.tryParse(json["club"]),
    emailVerified: json["email_verified"] is String
        ? int.tryParse(json["email_verified"])
        : json["email_verified"],
    phoneNoVerified: json["phone_no_verified"] is String
        ? int.tryParse(json["phone_no_verified"])
        : json["phone_no_verified"],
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
    "dob": dob == null
        ? null
        : "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
    "club": club == null
        ? null
        : "${club!.year.toString().padLeft(4, '0')}-${club!.month.toString().padLeft(2, '0')}-${club!.day.toString().padLeft(2, '0')}",
    "email_verified": emailVerified,
    "phone_no_verified": phoneNoVerified,
  };
}

class ProfessionalProfile {
  String? org;
  int? agegroups;
  int? experience;
  String? club;

  ProfessionalProfile({
    this.org,
    this.agegroups,
    this.experience,
    this.club,
  });

  factory ProfessionalProfile.fromJson(Map<String, dynamic> json) =>
      ProfessionalProfile(
        org: json["org"],
        agegroups: json["agegroups"] is String
            ? int.tryParse(json["agegroups"])
            : json["agegroups"],
        experience: json["experience"] is String
            ? int.tryParse(json["experience"])
            : json["experience"],
        club: json["club"],
      );

  Map<String, dynamic> toJson() => {
    "org": org,
    "agegroups": agegroups,
    "experience": experience,
    "club": club,
  };
}